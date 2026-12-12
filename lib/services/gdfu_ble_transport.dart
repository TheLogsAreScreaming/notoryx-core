import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:gdfu_client/gdfu_client.dart';

import '../utils/platform_info.dart';

/// A GDFU proxy heard in a scan.
class GdfuProxyCandidate {
  const GdfuProxyCandidate({
    required this.id,
    required this.name,
    required this.rssi,
    this.device,
  });

  final String id;
  final String name;
  final int rssi;
  final BluetoothDevice? device;
}

/// An open connection to a GDFU proxy.
abstract interface class GdfuProxyLink implements GdfuTransport {
  Future<void> disconnect();
}

/// Finds and connects to GDFU proxies; replaced in tests.
abstract interface class GdfuProxyFinder {
  Stream<List<GdfuProxyCandidate>> scan(Duration timeout);
  Future<void> stopScan();
  Future<GdfuProxyLink> connect(GdfuProxyCandidate proxy);
}

/// [GdfuProxyFinder] over flutter_blue_plus. The proxy is a second BLE
/// connection; the companion radio's connection is left alone.
class BleGdfuProxyFinder implements GdfuProxyFinder {
  const BleGdfuProxyFinder();

  @override
  Stream<List<GdfuProxyCandidate>> scan(Duration timeout) {
    unawaited(
      FlutterBluePlus.startScan(
        withServices: [Guid(gdfuServiceUuid)],
        webOptionalServices: [Guid(gdfuServiceUuid)],
        timeout: timeout,
        androidScanMode: AndroidScanMode.lowLatency,
      ),
    );
    return FlutterBluePlus.scanResults.map(
      (results) => [
        for (final r in results)
          GdfuProxyCandidate(
            id: r.device.remoteId.str,
            name: r.advertisementData.advName.isNotEmpty
                ? r.advertisementData.advName
                : r.device.platformName,
            rssi: r.rssi,
            device: r.device,
          ),
      ],
    );
  }

  @override
  Future<void> stopScan() async {
    if (FlutterBluePlus.isScanningNow) await FlutterBluePlus.stopScan();
  }

  @override
  Future<GdfuProxyLink> connect(GdfuProxyCandidate proxy) async {
    final device = proxy.device!;
    await device.connect(
      timeout: const Duration(seconds: 15),
      mtu: null,
      license: License.nonprofit,
    );
    try {
      // A 192-byte chunk needs the large MTU; only Android negotiates it here.
      if (PlatformInfo.isAndroid) await device.requestMtu(gdfuRequestedMtu);
      final services = await device.discoverServices();
      final service = services.firstWhere(
        (s) => s.uuid.str128.toLowerCase() == gdfuServiceUuid,
        orElse: () => throw const GdfuException('not a GDFU proxy'),
      );
      return _BleProxyLink(device, {
        for (final c in service.characteristics) c.uuid.str128.toLowerCase(): c,
      });
    } catch (_) {
      await device.disconnect();
      rethrow;
    }
  }
}

class _BleProxyLink implements GdfuProxyLink {
  _BleProxyLink(this._device, this._chars);

  final BluetoothDevice _device;
  final Map<String, BluetoothCharacteristic> _chars;

  BluetoothCharacteristic _char(String uuid) =>
      _chars[uuid] ??
      (throw GdfuException('proxy has no characteristic $uuid'));

  @override
  Future<void> disconnect() => _device.disconnect();

  @override
  Future<Uint8List> read(String characteristic) async =>
      Uint8List.fromList(await _char(characteristic).read());

  @override
  Future<void> write(
    String characteristic,
    Uint8List value, {
    bool withoutResponse = false,
  }) => _char(characteristic).write(value, withoutResponse: withoutResponse);

  @override
  Future<void> setNotify(String characteristic, bool enabled) =>
      _char(characteristic).setNotifyValue(enabled);

  @override
  Stream<Uint8List> notifications(String characteristic) =>
      _char(characteristic).onValueReceived.map(Uint8List.fromList);
}
