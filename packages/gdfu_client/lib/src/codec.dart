/// Encoders and decoders for the GDFU proxy's characteristic values.
///
/// Layouts follow gdfu-proxy `docs/PROTOCOL_BLE.md`: big-endian unless noted.
/// The one little-endian value is the Nordic `dfu_start_packet_t` carried by
/// `START_DFU`.
library;

import 'dart:typed_data';

/// Largest DATA_STREAM chunk the proxy and RF link accept.
const int gdfuChunkSize = 192;

/// Chunks the proxy queues before it drops writes (backpressure).
const int gdfuMaxQueuedChunks = 8;

/// Valid TX power range, dBm, for both the proxy and the target.
const int gdfuMinTxPowerDbm = 10;
const int gdfuMaxTxPowerDbm = 22;

/// GDFU radio profiles. Proxy and target bootloader must use the same one.
enum GdfuProfile {
  mhz433(1, 433175000),
  mhz864(2, 864100000),
  mhz915(3, 915000000);

  const GdfuProfile(this.id, this.frequencyHz);

  /// Wire value (1–3).
  final int id;

  /// Centre frequency as documented. The proxy reports the authoritative value
  /// in [RadioConfig.frequencyHz].
  final int frequencyHz;

  static GdfuProfile? fromId(int id) {
    for (final profile in values) {
      if (profile.id == id) return profile;
    }
    return null;
  }
}

/// STATUS state byte.
enum ProxyState {
  idle(0x01),
  busy(0x02),
  streaming(0x03),
  error(0x04),
  unknown(-1);

  const ProxyState(this.code);
  final int code;

  static ProxyState fromCode(int code) {
    for (final state in values) {
      if (state.code == code) return state;
    }
    return unknown;
  }
}

/// COMMAND opcodes.
abstract final class GdfuCommand {
  static const int selectTarget = 0x01;
  static const int startDfu = 0x02;
  static const int abort = 0x03;
  static const int resetRadio = 0x04;
  static const int finishDfu = 0x05;
}

/// FINISH_DFU flag: activate a bootloader without the GFSK marker. This is a
/// deliberate downgrade that removes radio DFU from the target.
const int finishForceBootloader = 0x01;

/// GDFU error codes carried in `STATUS.last_error`
/// (gdfu-bootloader `docs/PROTOCOL_DFU_GFSK.md`).
const Map<int, String> gdfuErrorMessages = {
  0: 'no error',
  1: 'unsupported protocol version',
  2: 'profile mismatch',
  3: 'wrong or expired target',
  4: 'wrong or expired session',
  5: 'malformed frame or CRC mismatch',
  6: 'sequence or offset mismatch',
  7: 'retry budget exhausted or timeout',
  8: 'image metadata, board or range invalid',
  9: 'image hash or CRC invalid',
  10: 'image metadata or board mismatch',
  11: 'flash failure',
  12: 'reserved',
  13: 'radio or BLE transport failure',
  14: 'target busy: a session is still open (clears after 30 s)',
  15: 'bootloader image is not a GFSK build for this board and band',
};

String gdfuErrorMessage(int code) =>
    gdfuErrorMessages[code] ?? 'unknown error $code';

/// Bootloader board IDs carried in target beacons. 0 means unknown.
const Map<int, String> gdfuBoardNames = {
  1: 'Heltec T114',
  2: 'ProMicro nRF52840',
  3: 'SenseCAP Solar P1',
  4: 'RAK3401',
  5: 'RAK4631',
  6: 'XIAO nRF52840',
  7: 'XIAO nRF52840 Sense',
  8: 'Wio Tracker L1',
};

ByteData _view(Uint8List bytes) => ByteData.sublistView(bytes);

/// VERSION_CAPS: `[proto_ver:1][proxy_fw_ver:3][profiles_mask:2][max_ble_chunk:2]`.
final class VersionCaps {
  const VersionCaps({
    required this.protocolVersion,
    required this.firmwareVersion,
    required this.profilesMask,
    required this.maxBleChunk,
  });

  final int protocolVersion;
  final String firmwareVersion;
  final int profilesMask;
  final int maxBleChunk;

  bool supportsProfile(GdfuProfile profile) =>
      profilesMask & (1 << (profile.id - 1)) != 0;

  static VersionCaps? parse(Uint8List raw) {
    if (raw.length < 8) return null;
    final v = _view(raw);
    return VersionCaps(
      protocolVersion: raw[0],
      firmwareVersion: '${raw[1]}.${raw[2]}.${raw[3]}',
      profilesMask: v.getUint16(4),
      maxBleChunk: v.getUint16(6),
    );
  }

  @override
  String toString() =>
      'VersionCaps(proto $protocolVersion, fw $firmwareVersion, '
      'profiles 0x${profilesMask.toRadixString(16)}, chunk $maxBleChunk)';
}

/// RADIO_CONFIG: `[profile:1][freq_hz:4][tx_power_dbm:1][bitrate_bps:4][dev_hz:4][rx_bw_hz:4]`.
///
/// Writes honour only the profile byte; see [encodeProfileWrite].
final class RadioConfig {
  const RadioConfig({
    required this.profileId,
    required this.frequencyHz,
    required this.txPowerDbm,
    required this.bitrateBps,
    required this.deviationHz,
    required this.rxBandwidthHz,
  });

  final int profileId;
  final int frequencyHz;
  final int txPowerDbm;
  final int bitrateBps;
  final int deviationHz;
  final int rxBandwidthHz;

  GdfuProfile? get profile => GdfuProfile.fromId(profileId);

  static RadioConfig? parse(Uint8List raw) {
    if (raw.length < 18) return null;
    final v = _view(raw);
    return RadioConfig(
      profileId: raw[0],
      frequencyHz: v.getUint32(1),
      txPowerDbm: v.getInt8(5),
      bitrateBps: v.getUint32(6),
      deviationHz: v.getUint32(10),
      rxBandwidthHz: v.getUint32(14),
    );
  }

  Uint8List encode() {
    final out = Uint8List(18);
    final v = _view(out);
    v.setUint8(0, profileId);
    v.setUint32(1, frequencyHz);
    v.setInt8(5, txPowerDbm);
    v.setUint32(6, bitrateBps);
    v.setUint32(10, deviationHz);
    v.setUint32(14, rxBandwidthHz);
    return out;
  }

  @override
  String toString() =>
      'RadioConfig(profile $profileId, $frequencyHz Hz, $txPowerDbm dBm, '
      '$bitrateBps bps, dev $deviationHz Hz, rxbw $rxBandwidthHz Hz)';
}

/// An 18-byte RADIO_CONFIG write that selects [profile]. The proxy ignores
/// every byte but the first.
Uint8List encodeProfileWrite(GdfuProfile profile) =>
    (Uint8List(18)..[0] = profile.id);

/// TX_POWER write value. Throws [RangeError] outside 10–22 dBm.
Uint8List encodeTxPower(int dbm) {
  RangeError.checkValueInInterval(
      dbm, gdfuMinTxPowerDbm, gdfuMaxTxPowerDbm, 'dbm');
  return Uint8List(1)..buffer.asByteData().setInt8(0, dbm);
}

int? parseTxPower(Uint8List raw) => raw.isEmpty ? null : _view(raw).getInt8(0);

/// STATUS: `[state:1][accepted_bytes:4][confirmed_bytes:4][last_error:1]`,
/// plus an optional `[ack_rssi:1 signed]` on newer proxies.
final class ProxyStatus {
  const ProxyStatus({
    required this.stateCode,
    required this.acceptedBytes,
    required this.confirmedBytes,
    required this.lastError,
    this.ackRssi,
  });

  final int stateCode;

  /// Bytes the proxy buffered. Never treat these as delivered.
  final int acceptedBytes;

  /// Bytes the target acknowledged over RF, init packet included.
  final int confirmedBytes;
  final int lastError;

  /// RSSI (dBm) of the target's last ACK/NACK; null if none or not reported.
  final int? ackRssi;

  ProxyState get state => ProxyState.fromCode(stateCode);

  static ProxyStatus? parse(Uint8List raw) {
    if (raw.length < 10) return null;
    final v = _view(raw);
    final rssi = raw.length > 10 ? v.getInt8(10) : 0;
    return ProxyStatus(
      stateCode: raw[0],
      acceptedBytes: v.getUint32(1),
      confirmedBytes: v.getUint32(5),
      lastError: raw[9],
      ackRssi: rssi == 0 ? null : rssi,
    );
  }

  @override
  String toString() =>
      'ProxyStatus(${state.name}, accepted $acceptedBytes, confirmed '
      '$confirmedBytes, error $lastError${ackRssi == null ? '' : ', rssi $ackRssi'})';
}

/// One entry of TARGET_DISCOVERY.
final class DiscoveredTarget {
  const DiscoveredTarget({
    required this.targetId,
    required this.profileId,
    required this.rssi,
    required this.ttlSeconds,
    this.boardId = 0,
  });

  /// Stable, MAC-derived target ID.
  final int targetId;
  final int profileId;
  final int rssi;

  /// Seconds until the proxy forgets the target. 0 means expired.
  final int ttlSeconds;

  /// Bootloader board ID (see [gdfuBoardNames]); 0 is unknown.
  final int boardId;

  bool get isLive => ttlSeconds > 0;
  String get idHex => '0x${targetId.toRadixString(16).padLeft(8, '0')}';
  String? get boardName => gdfuBoardNames[boardId];
  GdfuProfile? get profile => GdfuProfile.fromId(profileId);

  @override
  String toString() =>
      'DiscoveredTarget($idHex, profile $profileId, $rssi dBm, ttl $ttlSeconds s'
      '${boardName == null ? '' : ', $boardName'})';
}

/// TARGET_DISCOVERY: `[count:1] + count × [target_id:4][profile:1][rssi:1][ttl_s:2]`
/// followed, on newer proxies, by `count × [board_id:1]`.
List<DiscoveredTarget> parseDiscovery(Uint8List raw) {
  if (raw.isEmpty) return const [];
  final v = _view(raw);
  final count = raw[0];
  final boardsAt = raw.length >= 1 + count * 9 ? 1 + count * 8 : -1;
  final targets = <DiscoveredTarget>[];
  for (var i = 0; i < count; i++) {
    final base = 1 + i * 8;
    if (base + 8 > raw.length) break;
    targets.add(DiscoveredTarget(
      targetId: v.getUint32(base),
      profileId: raw[base + 4],
      rssi: v.getInt8(base + 5),
      ttlSeconds: v.getUint16(base + 6),
      boardId: boardsAt < 0 ? 0 : raw[boardsAt + i],
    ));
  }
  return targets;
}

/// `[cmd:1][payload…]`.
Uint8List encodeCommand(int command, [List<int> payload = const []]) =>
    Uint8List(1 + payload.length)
      ..[0] = command
      ..setRange(1, 1 + payload.length, payload);

Uint8List encodeSelectTarget(int targetId) {
  final payload = Uint8List(4);
  _view(payload).setUint32(0, targetId);
  return encodeCommand(GdfuCommand.selectTarget, payload);
}

/// Packed little-endian Nordic `dfu_start_packet_t`
/// (`[update_mode:1][padding:3][sd_size:4][bl_size:4][app_size:4]`).
///
/// An application update uses mode 0x04 and the word-aligned image size. A
/// SoftDevice and/or bootloader update uses mode 0x01/0x02/0x03 with an
/// application size of zero.
Uint8List encodeStartPacket({
  required int appSize,
  int softDeviceSize = 0,
  int bootloaderSize = 0,
}) {
  final out = Uint8List(16);
  final v = _view(out);
  if (softDeviceSize > 0 || bootloaderSize > 0) {
    v.setUint8(
        0, (softDeviceSize > 0 ? 0x01 : 0) | (bootloaderSize > 0 ? 0x02 : 0));
    v.setUint32(4, softDeviceSize, Endian.little);
    v.setUint32(8, bootloaderSize, Endian.little);
    return out;
  }
  v.setUint8(0, 0x04);
  v.setUint32(12, (appSize + 3) & ~3, Endian.little);
  return out;
}

/// Pads [chunk] with 0xFF to a multiple of 4 bytes, as the target requires
/// for application data.
Uint8List alignChunk(Uint8List chunk) {
  final rem = chunk.length % 4;
  if (rem == 0) return chunk;
  final out = Uint8List(chunk.length + 4 - rem)
    ..fillRange(0, chunk.length + 4 - rem, 0xff);
  out.setRange(0, chunk.length, chunk);
  return out;
}

/// Nordic CRC-16/CCITT-FALSE, as used for the manifest's `firmware_crc16`.
int crc16Nordic(List<int> data) {
  var crc = 0xffff;
  for (final byte in data) {
    crc = ((crc >> 8) & 0xff) | ((crc << 8) & 0xffff);
    crc ^= byte & 0xff;
    crc ^= (crc & 0xff) >> 4;
    crc ^= (crc << 12) & 0xffff;
    crc ^= ((crc & 0xff) << 5) & 0xffff;
  }
  return crc & 0xffff;
}

/// IEEE CRC-32, as used by proxy file uploads.
int crc32Ieee(List<int> data) {
  var crc = 0xffffffff;
  for (final byte in data) {
    crc ^= byte & 0xff;
    for (var bit = 0; bit < 8; bit++) {
      crc = (crc & 1) != 0 ? (crc >> 1) ^ 0xedb88320 : crc >> 1;
    }
  }
  return (crc ^ 0xffffffff) & 0xffffffff;
}
