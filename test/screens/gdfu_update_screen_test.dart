import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gdfu_client/gdfu_client.dart';
import 'package:gdfu_client/testing.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/screens/gdfu_update_screen.dart';
import 'package:meshcore_open/services/gdfu_ble_transport.dart';

class _Link implements GdfuProxyLink {
  _Link(this.fake);

  final FakeProxy fake;
  bool disconnected = false;

  @override
  Future<void> disconnect() async => disconnected = true;
  @override
  Future<Uint8List> read(String c) => fake.read(c);
  @override
  Future<void> write(String c, Uint8List v, {bool withoutResponse = false}) =>
      fake.write(c, v, withoutResponse: withoutResponse);
  @override
  Future<void> setNotify(String c, bool enabled) => fake.setNotify(c, enabled);
  @override
  Stream<Uint8List> notifications(String c) => fake.notifications(c);
}

class _Finder implements GdfuProxyFinder {
  _Finder(FakeProxy fake) : link = _Link(fake);

  final _Link link;

  @override
  Stream<List<GdfuProxyCandidate>> scan(Duration timeout) => Stream.value(
    const [GdfuProxyCandidate(id: 'AA:BB', name: 'GDFU-Proxy', rssi: -48)],
  );
  @override
  Future<void> stopScan() async {}
  @override
  Future<GdfuProxyLink> connect(GdfuProxyCandidate proxy) async => link;
}

// 3001 bytes: the last chunk is padded, and it shows as 3 KB.
final _image = List<int>.generate(3001, (i) => (i * 7) & 0xff);

Future<_Finder> _open(
  WidgetTester tester,
  FakeProxy fake, {
  Uint8List? zip,
}) async {
  tester.view.physicalSize = const Size(1200, 4000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final finder = _Finder(fake);
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: GdfuUpdateScreen(
        finder: finder,
        timeouts: fastTimeouts,
        pickFirmware: () async =>
            (name: 'repeater.zip', bytes: zip ?? appPackage(image: _image)),
      ),
    ),
  );
  await tester.tap(find.text('Find proxy'));
  await tester.pump();
  await tester.tap(find.text('GDFU-Proxy'));
  await _settle(tester);
  return finder;
}

/// Pumps frames, letting work that completes on the real event loop (some
/// of the screen's awaits after a tap) finish in between.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump(const Duration(milliseconds: 10));
  }
}

Future<void> _close(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 10));
}

void main() {
  testWidgets('updates a repeater and checks it restarted', (tester) async {
    final fake = FakeProxy();
    final finder = await _open(tester, fake);

    expect(find.text('Proxy firmware 2026.12.1'), findsOneWidget);
    expect(find.text('Transmit power: 10 dBm'), findsOneWidget);
    final start = find.byKey(const ValueKey('gdfu-start'));
    expect(tester.widget<FilledButton>(start).onPressed, isNull);

    await tester.tap(find.text('Choose a firmware file (.zip)'));
    await tester.pump();
    expect(find.text('repeater.zip'), findsOneWidget);
    expect(find.text('Application, 3 KB'), findsOneWidget);

    expect(find.text('RAK4631'), findsOneWidget);
    await tester.tap(find.text('RAK4631'));
    await tester.pump();
    await tester.tap(start);
    await tester.pumpAndSettle();
    expect(find.text('Update this repeater?'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Start update').last);

    for (var i = 0; i < 400; i++) {
      await tester.pump(const Duration(milliseconds: 10));
      if (find.textContaining('Update complete').evaluate().isNotEmpty) break;
    }
    expect(
      find.text(
        'Update complete. The repeater restarted with the new firmware.',
      ),
      findsOneWidget,
    );
    expect(fake.violations, isEmpty);
    expect(fake.received.length, greaterThanOrEqualTo(_image.length));

    await _close(tester);
    expect(finder.link.disconnected, isTrue);
  });

  testWidgets('refuses a file the proxy would reject', (tester) async {
    final fake = FakeProxy();
    await _open(tester, fake, zip: appPackage(image: _image, deviceType: 1));
    await tester.tap(find.text('Choose a firmware file (.zip)'));
    await tester.pump();
    expect(find.textContaining("This file can't be sent"), findsOneWidget);
    await tester.tap(find.text('RAK4631'));
    await tester.pump();
    final start = find.byKey(const ValueKey('gdfu-start'));
    expect(tester.widget<FilledButton>(start).onPressed, isNull);
    await _close(tester);
  });

  testWidgets('a repeater on another band cannot be picked', (tester) async {
    final fake = FakeProxy(targetProfileId: 1);
    await _open(tester, fake);
    await tester.tap(find.text('Choose a firmware file (.zip)'));
    await tester.pump();
    expect(find.textContaining('on another band'), findsOneWidget);
    await tester.tap(find.text('RAK4631'));
    await tester.pump();
    final start = find.byKey(const ValueKey('gdfu-start'));
    expect(tester.widget<FilledButton>(start).onPressed, isNull);
    await _close(tester);
  });

  testWidgets('band and power changes reach the proxy', (tester) async {
    final fake = FakeProxy(applyRadioWrites: true);
    await _open(tester, fake);
    await tester.tap(find.text('433 MHz'));
    await _settle(tester);
    expect(fake.profileId, GdfuProfile.mhz433.id);
    expect(
      tester
          .widget<SegmentedButton<GdfuProfile>>(
            find.byKey(const ValueKey('gdfu-band')),
          )
          .selected,
      {GdfuProfile.mhz433},
    );

    final slider = tester.widget<Slider>(find.byType(Slider));
    slider.onChangeEnd!(20);
    await _settle(tester);
    expect(fake.txPowerDbm, 20);
    expect(find.text('Transmit power: 20 dBm'), findsOneWidget);
    await _close(tester);
  });

  testWidgets('a proxy that ignores the band change says so', (tester) async {
    final fake = FakeProxy();
    await _open(tester, fake);
    await tester.tap(find.text('433 MHz'));
    await _settle(tester);
    expect(fake.profileId, GdfuProfile.mhz915.id);
    expect(find.textContaining("didn't accept the change"), findsOneWidget);
    await _close(tester);
  });
}
