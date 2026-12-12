import 'dart:convert';
import 'dart:typed_data';

import 'package:gdfu_client/gdfu_client.dart';
import 'package:test/test.dart';

import 'helpers.dart';

void main() {
  final image = List<int>.generate(1000, (i) => i & 0xff);

  test('valid application package', () {
    final p = FirmwarePackage.parse(appPackage(image: image));
    expect(p.kind, PackageKind.application);
    expect(p.image, image);
    expect(p.initPacket, [1, 2, 3, 4, 5, 6, 7, 8]);
    expect(p.crc16, crc16Nordic(image));
    expect(p.applicationVersion, 1);
    expect(p.bootloaderKeepsRadioDfu, isTrue);
  });

  void rejects(List<int> zip, Pattern message) => expect(
        () => FirmwarePackage.parse(Uint8List.fromList(zip)),
        throwsA(isA<FirmwarePackageException>()
            .having((e) => e.message, 'message', contains(message))),
      );

  test('CRC mismatch', () {
    rejects(appPackage(image: image, crc16: 0x1234), 'CRC16 mismatch');
  });

  test('wrong device type', () {
    rejects(appPackage(image: image, deviceType: 83), 'device_type 83');
  });

  test('wrong device revision for an application', () {
    rejects(appPackage(image: image, deviceRevision: 52840), 'device_revision');
  });

  test('compressed entries', () {
    rejects(storedZip({'manifest.json': utf8.encode('{}')}, method: 8),
        'compressed');
  });

  test('extra entry', () {
    final ok = appPackage(image: image);
    final extra = storedZip({'readme.txt': utf8.encode('hi')});
    rejects([...ok, ...extra], 'exactly');
  });

  test('not a ZIP', () {
    rejects(utf8.encode('hello world, not a zip at all!!!!'), 'not a ZIP');
  });

  test('escaped file name in manifest is refused like the proxy does', () {
    const manifest =
        '{"manifest": {"application": {"bin_file": "fw\\u002ebin", '
        '"dat_file": "fw.dat", "init_packet_data": {"device_type": 82, '
        '"device_revision": 65535, "firmware_crc16": 0}}}}';
    rejects(
        storedZip({
          'manifest.json': utf8.encode(manifest),
          'fw.dat': [1],
          'fw.bin': [1, 2, 3, 4],
        }),
        'exactly');
  });

  test('bootloader package without the GDFU marker is flagged', () {
    FirmwarePackage blPackage(List<int> bl) {
      final manifest = '{"manifest": {"bootloader": {"bin_file": "bl.bin", '
          '"dat_file": "bl.dat", "init_packet_data": {"device_type": 82, '
          '"device_revision": 52840, "firmware_crc16": ${crc16Nordic(bl)}}}}}';
      return FirmwarePackage.parse(storedZip({
        'manifest.json': utf8.encode(manifest),
        'bl.dat': [1, 2],
        'bl.bin': bl,
      }));
    }

    final bl = List<int>.filled(64, 0xaa);
    final p = blPackage(bl);
    expect(p.kind, PackageKind.bootloader);
    expect(p.bootloaderSize, 64);
    expect(p.bootloaderKeepsRadioDfu, isFalse);

    final marked = blPackage([...ascii.encode('xxGDFU-RF:yy'), ...bl]);
    expect(marked.bootloaderKeepsRadioDfu, isTrue);
  });
}
