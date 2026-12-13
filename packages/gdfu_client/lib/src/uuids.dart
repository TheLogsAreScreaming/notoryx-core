/// GATT identifiers of a GDFU proxy (gdfu-proxy `docs/PROTOCOL_BLE.md`).
library;

/// Advertised name of ESP32 GDFU proxies.
const String gdfuProxyName = 'GFSK DFU PROXY';

/// Requested ATT MTU.
const int gdfuRequestedMtu = 247;

const String _base = '7e4c2a10-8b31-4f9d-a600-00000000';

/// Primary service.
const String gdfuServiceUuid = '${_base}0000';

/// Characteristic UUIDs, lower-case, 128-bit.
abstract final class GdfuChar {
  static const String versionCaps = '${_base}0001';
  static const String releaseVersion = '${_base}0002';
  static const String radioConfig = '${_base}0010';
  static const String txPower = '${_base}0011';
  static const String targetDiscovery = '${_base}0020';
  static const String command = '${_base}0030';
  static const String dataStream = '${_base}0031';
  static const String status = '${_base}0032';
  static const String fileCommand = '${_base}0040';
  static const String fileData = '${_base}0041';
  static const String fileStatus = '${_base}0042';
  static const String fileStorage = '${_base}0043';
}
