/// Test helpers: firmware package builders and a simulated proxy.
library;

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:gdfu_client/gdfu_client.dart';

/// Builds a ZIP of stored entries (local headers only, like the reader needs).
Uint8List storedZip(Map<String, List<int>> files, {int method = 0}) {
  final out = BytesBuilder();
  for (final MapEntry(key: name, value: data) in files.entries) {
    final nameBytes = utf8.encode(name);
    final h = ByteData(30);
    h.setUint32(0, 0x04034b50, Endian.little);
    h.setUint16(4, 20, Endian.little);
    h.setUint16(8, method, Endian.little);
    h.setUint32(14, crc32Ieee(data), Endian.little);
    h.setUint32(18, data.length, Endian.little);
    h.setUint32(22, data.length, Endian.little);
    h.setUint16(26, nameBytes.length, Endian.little);
    out
      ..add(h.buffer.asUint8List())
      ..add(nameBytes)
      ..add(data);
  }
  return out.takeBytes();
}

/// A valid MeshCore-style application package.
Uint8List appPackage({
  required List<int> image,
  List<int> init = const [1, 2, 3, 4, 5, 6, 7, 8],
  int? crc16,
  int deviceType = 82,
  int deviceRevision = 65535,
}) {
  final manifest = '{"manifest": {"application": {"bin_file": "fw.bin", '
      '"dat_file": "fw.dat", "init_packet_data": {"application_version": 1, '
      '"device_revision": $deviceRevision, "device_type": $deviceType, '
      '"firmware_crc16": ${crc16 ?? crc16Nordic(image)}, '
      '"softdevice_req": [182]}}, "dfu_version": 0.5}}';
  return storedZip({
    'manifest.json': utf8.encode(manifest),
    'fw.dat': init,
    'fw.bin': image,
  });
}

enum FakeFault { none, targetErrorMidStream, bootFallback, startRejected }

/// Simulates a GDFU proxy and its target behind a [GdfuTransport].
final class FakeProxy implements GdfuTransport {
  FakeProxy({
    this.profileId = 3,
    this.txPowerDbm = 10,
    this.targetId = 0xcafe0001,
    this.targetProfileId = 3,
    this.targetLive = true,
    this.fault = FakeFault.none,
    this.applyRadioWrites = false,
  });

  int profileId;
  int txPowerDbm;
  final int targetId;
  final int targetProfileId;
  bool targetLive;
  final FakeFault fault;

  /// Whether profile and TX power writes take effect. A busy proxy ignores
  /// them, which is the default here so callers must read back.
  final bool applyRadioWrites;

  int state = 1;
  int accepted = 0;
  int confirmed = 0;
  int lastError = 0;
  bool _sawInit = false;

  final commands = <List<int>>[];
  final received = BytesBuilder();
  final violations = <String>[];
  final _status = StreamController<Uint8List>.broadcast();

  Uint8List _statusBytes() {
    final v = ByteData(11)
      ..setUint8(0, state)
      ..setUint32(1, accepted)
      ..setUint32(5, confirmed)
      ..setUint8(9, lastError)
      ..setInt8(10, -60);
    return v.buffer.asUint8List();
  }

  void _notify() {
    final bytes = _statusBytes();
    scheduleMicrotask(() => _status.add(bytes));
  }

  @override
  Future<Uint8List> read(String c) async {
    switch (c) {
      case GdfuChar.versionCaps:
        return Uint8List.fromList([1, 1, 0, 0, 0x00, 0x07, 0x00, 0xc0]);
      case GdfuChar.releaseVersion:
        return utf8.encode('2026.12.1');
      case GdfuChar.txPower:
        return Uint8List(1)..buffer.asByteData().setInt8(0, txPowerDbm);
      case GdfuChar.status:
        return _statusBytes();
      case GdfuChar.radioConfig:
        return RadioConfig(
          profileId: profileId,
          frequencyHz: GdfuProfile.fromId(profileId)?.frequencyHz ?? 0,
          txPowerDbm: txPowerDbm,
          bitrateBps: 80000,
          deviationHz: 28000,
          rxBandwidthHz: 187200,
        ).encode();
      case GdfuChar.targetDiscovery:
        final v = ByteData(10)
          ..setUint8(0, 1)
          ..setUint32(1, targetId)
          ..setUint8(5, targetProfileId)
          ..setInt8(6, -70)
          ..setUint16(7, targetLive ? 15 : 0)
          ..setUint8(9, 5);
        return v.buffer.asUint8List();
      default:
        throw StateError('unexpected read $c');
    }
  }

  @override
  Future<void> write(String c, Uint8List value,
      {bool withoutResponse = false}) async {
    if (c == GdfuChar.command) {
      commands.add(value);
      switch (value[0]) {
        case GdfuCommand.abort:
          state = 1;
          lastError = 0;
          accepted = confirmed = 0;
          _sawInit = false;
        case GdfuCommand.selectTarget:
          final id = ByteData.sublistView(value).getUint32(1);
          if (id == targetId && targetLive) {
            state = 1;
          } else {
            state = 4;
            lastError = 3;
          }
        case GdfuCommand.startDfu:
          if (fault == FakeFault.startRejected) {
            state = 4;
            lastError = 2;
          } else {
            state = 3;
          }
        case GdfuCommand.finishDfu:
          state = 1;
          lastError = 0;
          // The target reboots; a good image stops beaconing.
          targetLive = fault == FakeFault.bootFallback;
      }
      _notify();
      return;
    }
    if (c == GdfuChar.dataStream) {
      if (state != 3) violations.add('data while not streaming');
      if (value.length > gdfuChunkSize) violations.add('chunk too big');
      if (_sawInit && value.length % 4 != 0) {
        violations.add('unaligned chunk');
      }
      if (accepted - confirmed + value.length >
          gdfuChunkSize * gdfuMaxQueuedChunks) {
        violations.add('queue overflow');
      }
      if (_sawInit && withoutResponse == false) {
        violations.add('image chunk sent with response');
      }
      _sawInit = true;
      received.add(value);
      accepted += value.length;
      // The RF side confirms asynchronously.
      Future<void>.delayed(const Duration(milliseconds: 1), () {
        confirmed += value.length;
        if (fault == FakeFault.targetErrorMidStream && confirmed > 400) {
          state = 4;
          lastError = 11;
        }
        _notify();
      });
      return;
    }
    if (c == GdfuChar.radioConfig) {
      if (applyRadioWrites) profileId = value[0];
      return;
    }
    if (c == GdfuChar.txPower) {
      if (applyRadioWrites) txPowerDbm = parseTxPower(value)!;
      return;
    }
    throw StateError('unexpected write $c');
  }

  @override
  Future<void> setNotify(String c, bool enabled) async {}

  @override
  Stream<Uint8List> notifications(String c) =>
      c == GdfuChar.status ? _status.stream : const Stream.empty();
}

const fastTimeouts = DfuTimeouts(
  idle: Duration(milliseconds: 500),
  select: Duration(milliseconds: 200),
  selectAttempts: 2,
  selectRetryDelay: Duration(milliseconds: 10),
  start: Duration(milliseconds: 500),
  init: Duration(milliseconds: 500),
  chunk: Duration(milliseconds: 500),
  finish: Duration(milliseconds: 500),
  bootVerifyApplication: Duration(milliseconds: 100),
  bootVerifyBootloader: Duration(milliseconds: 100),
  statusPoll: Duration(milliseconds: 20),
  discoveryPoll: Duration(milliseconds: 10),
);
