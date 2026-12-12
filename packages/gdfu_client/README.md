# gdfu_client

Pure-Dart client for [GDFU](https://blog.meshcore.io/2026/12/09/gdfu-intro)
proxies. It updates MeshCore repeaters over the GFSK radio link, from a
Flutter app, through an ESP32 GDFU proxy.

```
your app ──BLE──▶ GDFU proxy (Heltec V3) ──GFSK──▶ repeater bootloader
```

The package has no Flutter or BLE dependency. You implement one small
interface, `GdfuTransport`, over your BLE library. The app's
flutter_blue_plus version is `lib/services/gdfu_ble_transport.dart`.
`package:gdfu_client/testing.dart` has a simulated proxy for tests.

## What it does

| Part | File | |
| --- | --- | --- |
| Characteristic codec | `lib/src/codec.dart` | VERSION_CAPS, RADIO_CONFIG, TX_POWER, TARGET_DISCOVERY, STATUS, commands, START packet, CRC-16/CRC-32 |
| Package check | `lib/src/firmware_package.dart` | Nordic DFU ZIP reader and the same validation rules the proxy applies |
| Proxy | `lib/src/proxy.dart` | Typed reads and writes, profile and TX power with read-back |
| Update | `lib/src/dfu_session.dart` | ABORT → SELECT → START → init → streamed image (8-chunk window on confirmed bytes) → FINISH → boot check |

Not included: the proxy's file storage characteristics (`0x0040`–`0x0043`),
because DFU never reads stored packages.

## Use

```dart
final package = FirmwarePackage.parse(zipBytes); // throws if the proxy would reject it
final proxy = GdfuProxy(transport);
await proxy.setProfile(GdfuProfile.mhz915);

// Send `start ota` to the repeater over MeshCore remote admin, then:
final target = (await proxy.readTargets()).firstWhere((t) => t.isLive);

final session = DfuSession(proxy: proxy, target: target, package: package);
session.progress.listen((p) => print('${p.phase.name} ${p.fraction}'));
await session.run(); // throws GdfuException or DfuCancelledException
```

## Before relying on it

- The protocol isn't versioned yet. Check `VersionCaps.protocolVersion == 1`
  when you connect.
- GDFU has no authentication or signing. Anyone in radio range of a repeater
  in its bootloader, or in BLE range of the proxy, can send it firmware.
- Tested here against a simulated proxy only. Run the bench test with real
  hardware before field use.

## Tests

```bash
dart pub get
dart test
```

## Credits

Protocol logic is ported from the GDFU app
([jbrazio/gdfu](https://github.com/jbrazio/gdfu), MIT, © João Brázio) and
follows the specs in
[gdfu-proxy](https://github.com/jbrazio/gdfu-proxy/blob/dev/docs/PROTOCOL_BLE.md)
and
[gdfu-bootloader](https://github.com/jbrazio/gdfu-bootloader/blob/dev/docs/PROTOCOL_DFU_GFSK.md).
See [NOTICE](NOTICE).
