/// Nordic DFU ZIP parsing and validation, matching the rules the GDFU proxy
/// applies (gdfu-proxy `docs/PROTOCOL_BLE.md`, "Firmware package rules").
library;

import 'dart:convert';
import 'dart:typed_data';

import 'codec.dart';

/// The package can't be sent to a GDFU target.
final class FirmwarePackageException implements Exception {
  const FirmwarePackageException(this.message);
  final String message;
  @override
  String toString() => 'FirmwarePackageException: $message';
}

/// Which manifest section the package carries.
enum PackageKind { application, softdeviceBootloader, softdevice, bootloader }

const _sectionKeys = {
  'application': PackageKind.application,
  'softdevice_bootloader': PackageKind.softdeviceBootloader,
  'softdevice': PackageKind.softdevice,
  'bootloader': PackageKind.bootloader,
};

const int _deviceType = 82;
const int _appDeviceRevision = 65535;
const int _sdBlDeviceRevision = 52840;
const int _maxEntryNameBytes = 63;

/// A validated firmware package, ready for [DfuSession].
final class FirmwarePackage {
  const FirmwarePackage({
    required this.kind,
    required this.initPacket,
    required this.image,
    required this.crc16,
    required this.deviceType,
    required this.deviceRevision,
    required this.applicationVersion,
    this.softDeviceSize = 0,
    this.bootloaderSize = 0,
  });

  final PackageKind kind;

  /// The `.dat` init packet, sent first.
  final Uint8List initPacket;

  /// The `.bin` image.
  final Uint8List image;
  final int crc16;
  final int deviceType;
  final int deviceRevision;
  final int applicationVersion;

  /// For SoftDevice/bootloader packages: how [image] splits. Both 0 for an
  /// application.
  final int softDeviceSize;
  final int bootloaderSize;

  bool get isApplication => kind == PackageKind.application;

  /// Whether a bootloader in this package keeps GDFU radio updates, by
  /// looking for the `GDFU-RF:` marker the target checks at FINISH. Always
  /// true when the package has no bootloader.
  bool get bootloaderKeepsRadioDfu {
    if (bootloaderSize == 0) return true;
    final bl = Uint8List.sublistView(
        image, softDeviceSize, softDeviceSize + bootloaderSize);
    const marker = [0x47, 0x44, 0x46, 0x55, 0x2d, 0x52, 0x46, 0x3a]; // GDFU-RF:
    outer:
    for (var i = 0; i + marker.length <= bl.length; i++) {
      for (var j = 0; j < marker.length; j++) {
        if (bl[i + j] != marker[j]) continue outer;
      }
      return true;
    }
    return false;
  }

  /// Parses and validates a Nordic DFU ZIP. Throws
  /// [FirmwarePackageException] if the proxy would reject it.
  static FirmwarePackage parse(Uint8List zip) {
    final entries = readStoredZip(zip);
    final manifestBytes = entries['manifest.json'];
    if (manifestBytes == null) {
      throw const FirmwarePackageException('manifest.json is missing');
    }

    final String manifestText;
    final Object? json;
    try {
      manifestText = utf8.decode(manifestBytes);
      json = jsonDecode(manifestText);
    } on FormatException {
      throw const FirmwarePackageException('manifest.json is not valid JSON');
    }
    final manifest = json is Map<String, Object?> ? json['manifest'] : null;
    if (manifest is! Map<String, Object?>) {
      throw const FirmwarePackageException('manifest.json has no "manifest"');
    }

    String? sectionKey;
    for (final key in _sectionKeys.keys) {
      if (manifest[key] != null) {
        sectionKey = key;
        break;
      }
    }
    final section = sectionKey == null ? null : manifest[sectionKey];
    if (section is! Map<String, Object?>) {
      throw const FirmwarePackageException('manifest has no image section');
    }

    final dat = section['dat_file'];
    final bin = section['bin_file'];
    if (dat is! String ||
        bin is! String ||
        dat.isEmpty ||
        bin.isEmpty ||
        !_isPlainUniqueString(manifestText, 'dat_file', dat) ||
        !_isPlainUniqueString(manifestText, 'bin_file', bin) ||
        {dat, bin, 'manifest.json'}.length != 3 ||
        entries.length != 3) {
      throw const FirmwarePackageException(
          'package must hold exactly manifest.json, the .dat and the .bin');
    }
    final initPacket = entries[dat];
    final image = entries[bin];
    if (initPacket == null || initPacket.isEmpty || image == null) {
      throw const FirmwarePackageException(
          'package must hold exactly manifest.json, the .dat and the .bin');
    }
    if (image.isEmpty) {
      throw const FirmwarePackageException('firmware image is empty');
    }

    final init = section['init_packet_data'];
    if (init is! Map<String, Object?>) {
      throw const FirmwarePackageException('manifest has no init_packet_data');
    }
    int intOr(Object? v, int fallback) => v is int ? v : fallback;
    final deviceType = intOr(init['device_type'], -1);
    final deviceRevision = intOr(init['device_revision'], -1);
    final declaredCrc = init['firmware_crc16'];

    final kind = _sectionKeys[sectionKey]!;
    var sdSize = 0;
    var blSize = 0;
    if (kind != PackageKind.application) {
      int sizeOf(Object? v) => v == null ? 0 : (v is int && v >= 0 ? v : -1);
      sdSize = kind == PackageKind.softdevice
          ? image.length
          : sizeOf(section['sd_size']);
      blSize = kind == PackageKind.bootloader
          ? image.length
          : sizeOf(section['bl_size']);
      if (sdSize < 0 || blSize < 0 || sdSize + blSize != image.length) {
        throw const FirmwarePackageException(
            'sd_size + bl_size does not match the image');
      }
    }

    final crc = crc16Nordic(image);
    if (declaredCrc is! int) {
      throw const FirmwarePackageException('manifest has no firmware_crc16');
    }
    if (declaredCrc != crc) {
      throw FirmwarePackageException(
          'CRC16 mismatch: manifest 0x${declaredCrc.toRadixString(16)}, '
          'image 0x${crc.toRadixString(16)}');
    }
    if (deviceType != _deviceType) {
      throw FirmwarePackageException(
          'device_type $deviceType is not supported (expected $_deviceType)');
    }
    final wantRevision = kind == PackageKind.application
        ? _appDeviceRevision
        : _sdBlDeviceRevision;
    if (deviceRevision != wantRevision) {
      throw FirmwarePackageException(
          'device_revision $deviceRevision is not supported '
          '(expected $wantRevision)');
    }

    return FirmwarePackage(
      kind: kind,
      initPacket: initPacket,
      image: image,
      crc16: crc,
      deviceType: deviceType,
      deviceRevision: deviceRevision,
      applicationVersion: intOr(init['application_version'], 0),
      softDeviceSize: sdSize,
      bootloaderSize: blSize,
    );
  }
}

/// The proxy reads these names with a plain scanner that rejects escapes and
/// repeated keys, which a JSON parser would quietly accept.
bool _isPlainUniqueString(String text, String key, String parsed) {
  final keyCount = RegExp('"$key"\\s*:').allMatches(text).length;
  final match = RegExp('"$key"\\s*:\\s*"([^"\\\\]*)"').firstMatch(text);
  return keyCount == 1 && match?.group(1) == parsed;
}

/// Reads a ZIP whose entries are all stored (method 0) by walking its local
/// file headers. Enough for adafruit-nrfutil output; no inflater needed.
Map<String, Uint8List> readStoredZip(Uint8List zip) {
  final v = ByteData.sublistView(zip);
  final entries = <String, Uint8List>{};
  var offset = 0;
  while (offset + 30 <= zip.length) {
    if (v.getUint32(offset, Endian.little) != 0x04034b50) break;
    final flags = v.getUint16(offset + 6, Endian.little);
    final method = v.getUint16(offset + 8, Endian.little);
    final size = v.getUint32(offset + 18, Endian.little);
    final nameLength = v.getUint16(offset + 26, Endian.little);
    final extraLength = v.getUint16(offset + 28, Endian.little);
    final nameStart = offset + 30;
    if (nameLength > _maxEntryNameBytes ||
        nameStart + nameLength > zip.length) {
      throw const FirmwarePackageException('ZIP entry name is invalid');
    }
    final String name;
    try {
      name = utf8.decode(
          Uint8List.sublistView(zip, nameStart, nameStart + nameLength));
    } on FormatException {
      throw const FirmwarePackageException('ZIP entry name is invalid');
    }
    if (entries.containsKey(name)) {
      throw FirmwarePackageException('ZIP has duplicate entry "$name"');
    }
    if (method != 0) {
      throw FirmwarePackageException(
          'ZIP entry "$name" is compressed; GDFU needs stored entries');
    }
    if ((flags & 0x08) != 0 && size == 0) {
      throw FirmwarePackageException(
          'ZIP entry "$name" uses a data descriptor; not supported');
    }
    final dataStart = nameStart + nameLength + extraLength;
    if (dataStart + size > zip.length) {
      throw const FirmwarePackageException('ZIP is truncated');
    }
    entries[name] = Uint8List.fromList(
        Uint8List.sublistView(zip, dataStart, dataStart + size));
    offset = dataStart + size;
  }
  if (entries.isEmpty) {
    throw const FirmwarePackageException('not a ZIP file');
  }
  return entries;
}
