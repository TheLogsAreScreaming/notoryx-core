/// The BLE seam. Implement it once for your stack (flutter_blue_plus,
/// flutter_reactive_ble, …); everything above it is plain Dart.
library;

import 'dart:typed_data';

/// GATT access to one connected GDFU proxy.
///
/// Characteristic IDs are the lower-case 128-bit UUID strings in `GdfuChar`.
/// Implementations connect, request [gdfuRequestedMtu] and discover the
/// [gdfuServiceUuid] service before handing the transport to `GdfuProxy`.
abstract interface class GdfuTransport {
  /// Reads a characteristic value.
  Future<Uint8List> read(String characteristic);

  /// Writes a characteristic value. `DATA_STREAM` chunks use
  /// [withoutResponse]; everything else waits for the write response.
  Future<void> write(
    String characteristic,
    Uint8List value, {
    bool withoutResponse = false,
  });

  /// Turns notifications on or off.
  Future<void> setNotify(String characteristic, bool enabled);

  /// Notified values of [characteristic] while notifications are on.
  Stream<Uint8List> notifications(String characteristic);
}
