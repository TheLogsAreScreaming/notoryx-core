/// Typed access to a GDFU proxy's characteristics.
library;

import 'dart:convert';
import 'dart:typed_data';

import 'codec.dart';
import 'transport.dart';
import 'uuids.dart';

/// A proxy operation failed or the proxy refused it.
final class GdfuException implements Exception {
  const GdfuException(this.message, {this.errorCode});
  final String message;

  /// GDFU error code from `STATUS.last_error`, when there is one.
  final int? errorCode;

  @override
  String toString() => errorCode == null
      ? 'GdfuException: $message'
      : 'GdfuException: $message (error $errorCode: ${gdfuErrorMessage(errorCode!)})';
}

/// High-level view of one connected proxy.
final class GdfuProxy {
  GdfuProxy(this.transport);

  final GdfuTransport transport;

  Future<VersionCaps> readVersionCaps() async {
    final caps = VersionCaps.parse(await transport.read(GdfuChar.versionCaps));
    if (caps == null) throw const GdfuException('VERSION_CAPS is too short');
    return caps;
  }

  /// Release string such as `2026.12.1`, or null on proxies without it.
  Future<String?> readReleaseVersion() async {
    try {
      return utf8.decode(await transport.read(GdfuChar.releaseVersion),
          allowMalformed: true);
    } on Object {
      return null;
    }
  }

  Future<RadioConfig> readRadioConfig() async {
    final config =
        RadioConfig.parse(await transport.read(GdfuChar.radioConfig));
    if (config == null) throw const GdfuException('RADIO_CONFIG is too short');
    return config;
  }

  /// Switches the proxy to [profile] and reads it back. The proxy refuses the
  /// change while a DFU session or command is running.
  Future<RadioConfig> setProfile(GdfuProfile profile) async {
    await transport.write(GdfuChar.radioConfig, encodeProfileWrite(profile));
    final config = await readRadioConfig();
    if (config.profileId != profile.id) {
      throw GdfuException(
          'proxy kept profile ${config.profileId}; it may be busy');
    }
    return config;
  }

  Future<int> readTxPower() async {
    final dbm = parseTxPower(await transport.read(GdfuChar.txPower));
    if (dbm == null) throw const GdfuException('TX_POWER is empty');
    return dbm;
  }

  /// Sets proxy TX power (10–22 dBm) and reads it back. The target uses the
  /// same value for the session.
  Future<int> setTxPower(int dbm) async {
    await transport.write(GdfuChar.txPower, encodeTxPower(dbm));
    final actual = await readTxPower();
    if (actual != dbm) {
      throw GdfuException('proxy kept $actual dBm; it may be busy');
    }
    return actual;
  }

  /// Targets the proxy currently hears, expired ones included.
  Future<List<DiscoveredTarget>> readTargets() async =>
      parseDiscovery(await transport.read(GdfuChar.targetDiscovery));

  Future<ProxyStatus?> readStatus() async =>
      ProxyStatus.parse(await transport.read(GdfuChar.status));

  /// Live target list, updated about once a second. Turns notifications on.
  Future<Stream<List<DiscoveredTarget>>> watchTargets() async {
    await transport.setNotify(GdfuChar.targetDiscovery, true);
    return transport
        .notifications(GdfuChar.targetDiscovery)
        .map(parseDiscovery);
  }

  Future<void> sendCommand(int command, [List<int> payload = const []]) =>
      transport.write(GdfuChar.command, encodeCommand(command, payload));

  /// Cancels any session or command chain. Always accepted.
  Future<void> abort() => sendCommand(GdfuCommand.abort);

  /// Reinitialises the proxy radio and clears the transfer.
  Future<void> resetRadio() => sendCommand(GdfuCommand.resetRadio);

  Future<void> writeData(Uint8List chunk, {bool withoutResponse = false}) =>
      transport.write(GdfuChar.dataStream, chunk,
          withoutResponse: withoutResponse);
}
