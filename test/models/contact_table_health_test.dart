import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/contact_table_health.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/widgets/contact_table_banner.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Contact contact(
  int n, {
  int daysAgo = 0,
  bool favorite = false,
  int type = advTypeChat,
  String? name,
}) => Contact(
  publicKey: Uint8List.fromList(List.filled(32, n)),
  name: name ?? 'Node $n',
  type: type,
  pathLength: 0,
  path: Uint8List(0),
  flags: favorite ? contactFlagFavorite : 0,
  lastSeen: DateTime.now().subtract(Duration(days: daysAgo)),
);

class _Radio extends MeshCoreConnector {
  _Radio(this._contacts);
  final List<Contact> _contacts;

  @override
  bool get isConnected => true;

  @override
  List<Contact> get contacts => _contacts;
}

Future<void> pumpSheet(WidgetTester tester, List<Contact> contacts) async {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 2.5;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<MeshCoreConnector>(
          create: (_) => _Radio(contacts),
        ),
        ChangeNotifierProvider(create: (_) => AppSettingsService()),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showContactTableSheet(context),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

List<String> shownNames(WidgetTester tester) => [
  for (final tile in tester.widgetList<CheckboxListTile>(
    find.byType(CheckboxListTile),
  ))
    ((tile.title! as Text).data!),
];

Future<void> pumpNotice(
  WidgetTester tester,
  ContactTableHealth health, {
  VoidCallback? onFreeUp,
}) => tester.pumpWidget(
  MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(
      body: ContactTableNotice(health: health, onFreeUp: onFreeUp ?? () {}),
    ),
  ),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ContactTableHealth', () {
    ContactTableHealth h(int used, int max) =>
        ContactTableHealth(used: used, max: max, overwriteOldest: false);

    test('below 90% is fine', () {
      expect(h(314, 350).level, ContactTableLevel.ok);
      expect(h(314, 350).needsAttention, isFalse);
    });

    test('90% and up is nearly full', () {
      expect(h(315, 350).level, ContactTableLevel.nearlyFull);
      expect(h(315, 350).percent, 90);
      expect(h(349, 350).level, ContactTableLevel.nearlyFull);
    });

    test('at the limit is full', () {
      expect(h(350, 350).level, ContactTableLevel.full);
      expect(h(351, 350).fraction, 1);
    });

    test('percent rounds down so 89.9% is not shown as 90%', () {
      expect(h(899, 1000).percent, 89);
    });

    test('an unknown limit never warns', () {
      expect(h(10, 0).level, ContactTableLevel.ok);
      expect(h(10, 0).fraction, 0);
    });
  });

  group('contactRemovalSuggestions', () {
    test('least recently heard first, favorites never suggested', () {
      final list = contactRemovalSuggestions([
        contact(1, daysAgo: 2),
        contact(2, daysAgo: 30, favorite: true),
        contact(3, daysAgo: 9),
        contact(4),
      ]);
      expect(list.map((c) => c.name), ['Node 3', 'Node 1', 'Node 4']);
    });

    test('by name ignores case', () {
      final list = contactRemovalSuggestions([
        contact(1, name: 'delta'),
        contact(2, name: 'Alpha'),
        contact(3, name: 'charlie', favorite: true),
        contact(4, name: 'Bravo'),
      ], sort: ContactRemovalSort.name);
      expect(list.map((c) => c.name), ['Alpha', 'Bravo', 'delta']);
    });

    test('by type groups node types, oldest first within each', () {
      final list = contactRemovalSuggestions([
        contact(1, daysAgo: 1, type: advTypeRepeater),
        contact(2, daysAgo: 1),
        contact(3, daysAgo: 5, type: advTypeRepeater),
        contact(4, daysAgo: 4),
      ], sort: ContactRemovalSort.type);
      expect(list.map((c) => c.name), ['Node 4', 'Node 2', 'Node 3', 'Node 1']);
    });

    test('all favorites gives nothing to suggest', () {
      expect(contactRemovalSuggestions([contact(1, favorite: true)]), isEmpty);
    });
  });

  group('contactTableHealthOf', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      PrefsManager.reset();
      await PrefsManager.initialize();
    });

    test('nothing while disconnected', () {
      final connector = MeshCoreConnector()
        ..debugSetContactTable(maxContacts: 10);
      expect(connector.maxContactsReported, isTrue);
      expect(contactTableHealthOf(connector), isNull);
    });

    test('the default limit is not treated as reported', () {
      expect(MeshCoreConnector().maxContactsReported, isFalse);
    });
  });

  group('ContactTableNotice', () {
    testWidgets('nearly full, radio replaces oldest', (tester) async {
      var tapped = false;
      await pumpNotice(
        tester,
        const ContactTableHealth(used: 322, max: 350, overwriteOldest: true),
        onFreeUp: () => tapped = true,
      );
      expect(find.text('Radio contact list 92% full'), findsOneWidget);
      expect(find.text('322 of 350 contacts'), findsOneWidget);
      expect(find.textContaining('replaces the contact heard'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('contact-table-free-up')));
      expect(tapped, isTrue);
    });

    testWidgets('full, radio stops adding', (tester) async {
      await pumpNotice(
        tester,
        const ContactTableHealth(used: 350, max: 350, overwriteOldest: false),
      );
      expect(find.text('Radio contact list is full'), findsOneWidget);
      expect(find.textContaining('stops adding new contacts'), findsOneWidget);
      expect(find.byIcon(Icons.error_outline), findsOneWidget);
    });
  });

  group('Free up space sheet', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      PrefsManager.reset();
      await PrefsManager.initialize();
    });

    final contacts = [
      contact(1, daysAgo: 0, name: 'Zulu'),
      contact(2, daysAgo: 2, name: 'Mike'),
      contact(3, daysAgo: 5, name: 'Alpha'),
      contact(4, daysAgo: 9, name: 'Echo'),
      contact(5, daysAgo: 30, name: 'Kept', favorite: true),
    ];

    testWidgets('nothing ticked: the button names no count', (tester) async {
      await pumpSheet(tester, contacts);
      expect(find.text('Remove contacts'), findsOneWidget);
      final button = tester.widget<FilledButton>(
        find.byKey(const ValueKey('contact-table-remove')),
      );
      expect(button.onPressed, isNull);
      expect(shownNames(tester), ['Echo', 'Alpha', 'Mike', 'Zulu']);
    });

    testWidgets('sorting by name reorders the list', (tester) async {
      await pumpSheet(tester, contacts);
      await tester.tap(find.byKey(const ValueKey('contact-table-sort')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Name').last);
      await tester.pumpAndSettle();
      expect(shownNames(tester), ['Alpha', 'Echo', 'Mike', 'Zulu']);
    });

    testWidgets('quick select ticks everything older than the period', (
      tester,
    ) async {
      await pumpSheet(tester, contacts);
      expect(find.text('1 day (3)'), findsOneWidget);
      expect(find.text('3 days (2)'), findsOneWidget);
      expect(find.text('5 days (2)'), findsOneWidget);
      expect(find.text('7 days (1)'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('contact-table-select-3')));
      await tester.pumpAndSettle();
      expect(find.text('Remove 2 contacts'), findsOneWidget);
      final ticked = [
        for (final tile in tester.widgetList<CheckboxListTile>(
          find.byType(CheckboxListTile),
        ))
          if (tile.value ?? false) (tile.title! as Text).data,
      ];
      expect(ticked, ['Echo', 'Alpha']);

      await tester.tap(find.byKey(const ValueKey('contact-table-clear')));
      await tester.pumpAndSettle();
      expect(find.text('Remove contacts'), findsOneWidget);
    });

    testWidgets('the automatic setting is in the sheet and saves', (
      tester,
    ) async {
      await pumpSheet(tester, contacts);
      final row = find.byKey(const ValueKey('contact-table-auto-remove'));
      expect(row, findsOneWidget);
      expect(
        find.descendant(of: row, matching: find.text('Off')),
        findsOneWidget,
      );

      await tester.tap(find.descendant(of: row, matching: find.text('Off')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('3 days').last);
      await tester.pumpAndSettle();
      expect(find.text('Remove old nodes automatically?'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('auto-remove-confirm')));
      await tester.pumpAndSettle();

      final settings = tester
          .element(find.text('open'))
          .read<AppSettingsService>();
      expect(settings.settings.autoRemoveOldNodesDays, 3);
    });
  });

  test('automatic removal offers 1, 3 and 5 days', () {
    expect(autoRemoveOldNodesChoices, [0, 1, 3, 5, 7, 14, 30, 60, 90]);
  });
}
