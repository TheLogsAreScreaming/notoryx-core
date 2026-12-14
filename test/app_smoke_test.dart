// Whole-app smoke test: builds the app with the same wiring as a cold start
// (`buildApp()` in main.dart), connects the built-in demo radio and visits
// each main tab. It catches start-up crashes and broken screens that
// per-screen tests miss.
//
// What it doesn't cover: there is no phone here, so platform plugins
// (Bluetooth, notifications, storage paths) answer as if absent, and it
// says nothing about start-up time or memory on a real device.

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/demo_companion.dart';
import 'package:meshcore_open/main.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Pumps frames until [condition] holds, letting real time pass for the
/// demo radio between frames.
Future<void> _pumpUntil(
  WidgetTester tester,
  String what,
  bool Function() condition, {
  Duration timeout = const Duration(seconds: 60),
}) async {
  final deadline = DateTime.now().add(timeout);
  while (!condition()) {
    if (DateTime.now().isAfter(deadline)) {
      throw StateError('Timed out waiting for $what');
    }
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    final tmp = Directory.systemTemp.createTempSync('app_smoke').path;
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (call) async => tmp,
    );
    // Deep links: no link opened the app, and none arrives.
    messenger.setMockMethodCallHandler(
      const MethodChannel('com.llfbandit.app_links/messages'),
      (call) async => null,
    );
    messenger.setMockStreamHandler(
      const EventChannel('com.llfbandit.app_links/events'),
      MockStreamHandler.inline(onListen: (arguments, events) {}),
    );
    // Network: offline, as a phone out in the field often is.
    messenger.setMockMethodCallHandler(
      const MethodChannel('dev.fluttercommunity.plus/connectivity'),
      (call) async => ['none'],
    );
    messenger.setMockStreamHandler(
      const EventChannel('dev.fluttercommunity.plus/connectivity_status'),
      MockStreamHandler.inline(onListen: (arguments, events) {}),
    );
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
  });

  testWidgets(
    'the app starts, connects to the demo radio and opens every main tab',
    (tester) async {
      tester.view.physicalSize = const Size(1080, 2340);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);

      // The real tile cache keeps its index in a database only a device
      // has; this one keeps nothing.
      final tiles = CacheManager(
        Config('app_smoke_tiles', repo: NonStoringObjectProvider()),
      );
      final app = (await tester.runAsync(
        () => buildApp(tileCacheManager: tiles),
      ))!;
      await tester.pumpWidget(app);
      await tester.pump();

      // A fresh install opens on Home.
      expect(find.text('Home'), findsWidgets);
      final radio = tester
          .widget<MeshCoreApp>(find.byType(MeshCoreApp))
          .connector;
      addTearDown(() => tester.runAsync(radio.disconnect));

      await tester.runAsync(
        () => radio.connectTcp(host: demoRadioHost, port: 1),
      );
      await _pumpUntil(tester, 'the demo radio', () => radio.isConnected);
      await _pumpUntil(
        tester,
        'the demo contacts',
        () => radio.contacts.length >= 5,
      );

      Future<void> openTab(String tab) async {
        final target = find.text(tab).hitTestable();
        if (target.evaluate().isEmpty) {
          final shown = find
              .byType(Text)
              .hitTestable()
              .evaluate()
              .map((e) => (e.widget as Text).data)
              .whereType<String>()
              .take(40)
              .join(' | ');
          fail('No "$tab" button to tap. On screen: $shown');
        }
        await tester.tap(target.last);
        // Let the tab's crossfade finish; the demo radio keeps running.
        for (var i = 0; i < 10; i++) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 50)),
          );
          await tester.pump(const Duration(milliseconds: 100));
        }
        expect(tester.takeException(), isNull, reason: 'opening $tab threw');
      }

      for (final tab in ['Chats', 'Nodes', 'Map', 'Home']) {
        await openTab(tab);
      }

      // The demo's conversations reach the Chats list.
      await openTab('Chats');
      expect(find.text('Camp North'), findsWidgets);

      // Close the app, and let the map tile cache's 10-second cleanup
      // (flutter_cache_manager) run out so no timer outlives the test.
      await tester.runAsync(radio.disconnect);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 15));
    },
    timeout: const Timeout(Duration(minutes: 4)),
  );
}
