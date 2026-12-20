// Issue #7: the map, routes and paths can be used with a screen reader.
// These check what a screen reader is given; how it sounds on a phone is
// for the TalkBack/VoiceOver walkthrough in
// docs/test-sessions/SCREEN_READER_WALKTHROUGH_issue7.md.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/l10n/app_localizations_en.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/screens/channel_message_path_screen.dart';
import 'package:meshcore_open/screens/map_list_screen.dart';
import 'package:meshcore_open/screens/map_screen.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/waypoint_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/widgets/quick_switch_bar.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Contact _contact(
  int seed,
  String name,
  double? lat,
  double? lon, {
  int pathLength = 0,
  List<int> path = const [],
  List<int>? key,
}) => Contact(
  publicKey: Uint8List.fromList(key ?? List.generate(32, (i) => i + seed)),
  name: name,
  type: advTypeRepeater,
  path: Uint8List.fromList(path),
  pathLength: pathLength,
  latitude: lat,
  longitude: lon,
  lastSeen: DateTime.now().subtract(const Duration(minutes: 5)),
);

class _Radio extends MeshCoreConnector {
  _Radio(this.lat, this.lon, this.all);
  final double? lat, lon;
  final List<Contact> all;
  @override
  double? get selfLatitude => lat;
  @override
  double? get selfLongitude => lon;
  @override
  List<Contact> get allContactsUnfiltered => all;
  @override
  List<Contact> get allContacts => all;
  @override
  List<Contact> get contacts => all;
}

/// Words that would make a radio route sound like a way to walk.
final _groundWords = RegExp(
  r'walk|trail|hike|on foot|ground',
  caseSensitive: false,
);

/// The largest text size the app is checked at (Android's maximum).
const _largest = 3.12;

void main() {
  late SharedPreferences prefs;
  setUp(() async {
    PrefsManager.reset();
    SharedPreferences.setMockInitialValues({});
    await PrefsManager.initialize();
    prefs = await SharedPreferences.getInstance();
    final tmp = Directory.systemTemp.createTempSync('routes').path;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => tmp,
        );
  });

  Widget app(_Radio radio, Widget home, {double textScale = 1}) =>
      MultiProvider(
        providers: [
          ChangeNotifierProvider<MeshCoreConnector>.value(value: radio),
          ChangeNotifierProvider<AppSettingsService>(
            create: (_) => AppSettingsService(),
          ),
          ChangeNotifierProvider<WaypointStore>(
            create: (_) => WaypointStore(prefs),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: home,
        ),
      );

  void phone(WidgetTester tester) {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.reset);
  }

  void screenReaderOn(WidgetTester tester) {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(accessibleNavigation: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
  }

  final radio = _Radio(35.0, -80.0, [
    _contact(1, 'Near hut', 35.01, -79.99),
    _contact(2, 'Far peak', 35.1, -80.0, pathLength: 2, path: [0xA1, 0xB2]),
    _contact(3, 'Quiet ridge', 34.9, -80.0, pathLength: -1),
  ]);

  group('route evidence', () {
    test('says how messages travel over the radio, never on the ground', () {
      final l10n = AppLocalizationsEn();
      final [direct, via, none] = radio.all;
      expect(mapListRoute(l10n, direct), 'radio route: direct');
      expect(mapListRoute(l10n, via), 'radio route: 2 hops via A1,B2');
      expect(mapListRoute(l10n, none), 'no radio route learned yet');
      for (final c in radio.all) {
        expect(mapListRoute(l10n, c), isNot(contains(_groundWords)));
      }
    });

    test('no locale words a radio route or hop as a walking route', () {
      for (final locale in AppLocalizations.supportedLocales) {
        final t = lookupAppLocalizations(locale);
        for (final s in [
          t.ml_route('x'),
          t.ml_routeVia('x', 'y'),
          t.ml_routeNone,
          t.ml_hop(1, 2, 'x'),
        ]) {
          expect(s, isNot(contains(_groundWords)), reason: locale.toString());
        }
      }
    });
  });

  group('map as a list', () {
    testWidgets('each node is one button with distance, direction, age and '
        'radio route', (tester) async {
      phone(tester);
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(app(radio, const MapListScreen()));
      await tester.pumpAndSettle();

      SemanticsNode row(String name) =>
          tester.getSemantics(find.widgetWithText(ListTile, name));
      final far = row('Far peak');
      expect(far.hasFlag(SemanticsFlag.isButton), isTrue);
      expect(far.getSemanticsData().hasAction(SemanticsAction.tap), isTrue);
      expect(
        far.label,
        allOf(
          contains('Far peak'),
          contains(RegExp(r'\d+(\.\d)? km north')),
          contains('heard 5m ago'),
          contains('radio route: 2 hops via A1,B2'),
        ),
      );
      expect(row('Near hut').label, contains('radio route: direct'));
      expect(row('Quiet ridge').label, contains('no radio route learned yet'));
      for (final name in ['Far peak', 'Near hut', 'Quiet ridge']) {
        expect(row(name).label, isNot(contains(_groundWords)));
      }
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      handle.dispose();
    });

    testWidgets('reads whole at the largest text size', (tester) async {
      phone(tester);
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        app(radio, const MapListScreen(), textScale: _largest),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      // Scroll to the last row: nothing is cut off on the way.
      await tester.scrollUntilVisible(find.text('Waypoints (0)'), 300);
      expect(tester.takeException(), isNull);
      expect(
        tester.getSemantics(find.widgetWithText(ListTile, 'Quiet ridge')).label,
        contains('no radio route learned yet'),
      );
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      handle.dispose();
    });
  });

  group('Map tab', () {
    testWidgets('opens on the list with a screen reader, with the tab bar '
        'and a labelled way to the map', (tester) async {
      phone(tester);
      screenReaderOn(tester);
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        app(radio, const MapScreen(hideBackButton: true)),
      );
      await tester.pump();
      expect(find.byType(MapListScreen), findsOneWidget);
      expect(find.byType(QuickSwitchBar), findsOneWidget);
      expect(find.byType(BackButton), findsNothing);
      final showMap = tester.getSemantics(
        find.byKey(const ValueKey('map-list-show-map')),
      );
      expect(showMap.label, 'Show map');
      expect(showMap.hasFlag(SemanticsFlag.isButton), isTrue);
      expect(find.text('Far peak'), findsOneWidget);
      handle.dispose();
    });

    testWidgets('the list stands in only until the map is chosen', (
      tester,
    ) async {
      var chosen = 0;
      phone(tester);
      await tester.pumpWidget(
        app(radio, MapListScreen(onShowMap: () => chosen++)),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('map-list-show-map')));
      expect(chosen, 1);
    });
  });

  group('message path', () {
    testWidgets('each hop is one sentence: which hop, where from you and '
        'how fresh', (tester) async {
      phone(tester);
      final handle = tester.ensureSemantics();
      final hopRadio = _Radio(35.0, -80.0, [
        _contact(
          9,
          'Ridge repeater',
          35.1,
          -80.0,
          key: [0xAB, ...List.generate(31, (i) => i + 9)],
        ),
      ]);
      final message = ChannelMessage(
        senderName: 'Alice',
        text: 'hello',
        timestamp: DateTime.now(),
        isOutgoing: false,
        status: ChannelMessageStatus.sent,
        pathLength: 2,
        pathBytes: Uint8List.fromList([0xAB, 0xCD]),
        channelIndex: 0,
      );
      await tester.pumpWidget(
        app(
          hopRadio,
          ChannelMessagePathScreen(message: message, channelMessage: true),
        ),
      );
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      final hop1 = find.bySemanticsLabel(
        RegExp(r'^Radio hop 1 of 2: .*Ridge repeater'),
      );
      expect(hop1, findsOneWidget);
      expect(
        tester.getSemantics(hop1).label,
        allOf(contains(RegExp(r'km north')), contains('heard 5m ago')),
      );
      final hop2 = tester.getSemantics(
        find.bySemanticsLabel(RegExp(r'^Radio hop 2 of 2: ')),
      );
      expect(hop2.label, contains('No location'));
      // Raw coordinates are not read out.
      expect(find.bySemanticsLabel(RegExp(r'35\.10000')), findsNothing);
      expect(hop2.label, isNot(contains(_groundWords)));
      handle.dispose();
    });
  });
}
