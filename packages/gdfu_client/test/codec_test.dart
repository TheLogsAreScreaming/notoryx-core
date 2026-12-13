import 'dart:convert';
import 'dart:typed_data';

import 'package:gdfu_client/gdfu_client.dart';
import 'package:test/test.dart';

Uint8List b(List<int> bytes) => Uint8List.fromList(bytes);

void main() {
  group('CRC', () {
    // Reference values from the GDFU app's codec tests and the CRC catalogue.
    test('CRC-16/CCITT-FALSE check values', () {
      expect(crc16Nordic(const []), 0xffff);
      expect(crc16Nordic(ascii.encode('123456789')), 0x29b1);
    });

    test('CRC-32/IEEE check value', () {
      expect(crc32Ieee(ascii.encode('123456789')), 0xcbf43926);
    });
  });

  group('STATUS', () {
    // Vectors from gdfu lib/codec.test.ts.
    test('11-byte frame carries ACK RSSI', () {
      final s = ProxyStatus.parse(b([3, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0xf0]))!;
      expect(s.state, ProxyState.streaming);
      expect(s.acceptedBytes, 0x100);
      expect(s.confirmedBytes, 0x100);
      expect(s.lastError, 0);
      expect(s.ackRssi, -16);
    });

    test('10-byte legacy frame has no RSSI', () {
      final s = ProxyStatus.parse(b([3, 0, 0, 1, 0, 0, 0, 1, 0, 0]))!;
      expect(s.ackRssi, isNull);
    });

    test('RSSI byte of 0 means none', () {
      final s = ProxyStatus.parse(b([3, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0]))!;
      expect(s.ackRssi, isNull);
    });

    test('short frame is rejected', () {
      expect(ProxyStatus.parse(b([1, 2, 3])), isNull);
    });
  });

  group('TARGET_DISCOVERY', () {
    final record = [0xde, 0xad, 0xbe, 0xef, 3, 0xb5, 0x00, 0x0f];

    test('with board trailer', () {
      final t = parseDiscovery(b([1, ...record, 5])).single;
      expect(t.targetId, 0xdeadbeef);
      expect(t.idHex, '0xdeadbeef');
      expect(t.profile, GdfuProfile.mhz915);
      expect(t.rssi, -75);
      expect(t.ttlSeconds, 15);
      expect(t.boardName, 'RAK4631');
      expect(t.isLive, isTrue);
    });

    test('older proxy without trailer', () {
      final t = parseDiscovery(b([1, ...record])).single;
      expect(t.boardId, 0);
    });

    test('empty list', () {
      expect(parseDiscovery(b([0])), isEmpty);
    });
  });

  test('VERSION_CAPS', () {
    final caps = VersionCaps.parse(b([1, 1, 0, 0, 0x00, 0x07, 0x00, 0xc0]))!;
    expect(caps.protocolVersion, 1);
    expect(caps.firmwareVersion, '1.0.0');
    expect(caps.maxBleChunk, 192);
    expect(caps.supportsProfile(GdfuProfile.mhz915), isTrue);
  });

  test('RADIO_CONFIG round trip', () {
    const config = RadioConfig(
      profileId: 3,
      frequencyHz: 915000000,
      txPowerDbm: 10,
      bitrateBps: 80000,
      deviationHz: 28000,
      rxBandwidthHz: 187200,
    );
    final raw = config.encode();
    expect(raw.length, 18);
    expect(raw.sublist(0, 6), [3, 0x36, 0x89, 0xca, 0xc0, 10]);
    final parsed = RadioConfig.parse(raw)!;
    expect(parsed.profile, GdfuProfile.mhz915);
    expect(parsed.frequencyHz, 915000000);
    expect(parsed.rxBandwidthHz, 187200);
    expect(encodeProfileWrite(GdfuProfile.mhz915), [3, ...List.filled(17, 0)]);
  });

  test('TX_POWER range', () {
    expect(encodeTxPower(22), [22]);
    expect(() => encodeTxPower(9), throwsRangeError);
    expect(() => encodeTxPower(23), throwsRangeError);
  });

  group('commands', () {
    test('SELECT_TARGET is big-endian', () {
      expect(encodeSelectTarget(0x01020304), [1, 1, 2, 3, 4]);
    });

    test('START packet for an application is little-endian, word-aligned', () {
      final p = encodeStartPacket(appSize: 0x1235);
      expect(p, [4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0x38, 0x12, 0, 0]);
    });

    test('START packet for SoftDevice + bootloader', () {
      final p = encodeStartPacket(
          appSize: 0, softDeviceSize: 0x100, bootloaderSize: 0x200);
      expect(p, [3, 0, 0, 0, 0, 1, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0]);
    });

    test('final chunk is padded with 0xFF', () {
      expect(alignChunk(b([1, 2, 3, 4, 5])), [1, 2, 3, 4, 5, 0xff, 0xff, 0xff]);
      expect(alignChunk(b([1, 2, 3, 4])), [1, 2, 3, 4]);
    });
  });

  test('error messages', () {
    expect(gdfuErrorMessage(2), 'profile mismatch');
    expect(gdfuErrorMessage(99), 'unknown error 99');
  });
}
