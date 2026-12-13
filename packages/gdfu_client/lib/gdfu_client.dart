/// Client for GDFU (GFSK Device Firmware Update) proxies.
///
/// Implement [GdfuTransport] over your BLE stack, wrap it in a [GdfuProxy],
/// parse a firmware ZIP with [FirmwarePackage.parse], and run a [DfuSession].
library;

export 'src/codec.dart';
export 'src/dfu_session.dart';
export 'src/firmware_package.dart';
export 'src/proxy.dart';
export 'src/transport.dart';
export 'src/uuids.dart';
