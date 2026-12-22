// A node using a favourite's name on a different radio is marked in the
// contacts list and in its chat, in words and with an icon.
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart'
    show FlutterLocalNotificationsPlatform;
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/screens/contacts_screen.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/ui_view_state_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:meshcore_open/widgets/lookalike_banner.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Notifications extends FlutterLocalNotificationsPlatform {
  @override
  Future<void> cancel({required int id}) async {}
}

class _Radio extends MeshCoreConnector {
  final known = <Contact>[];

  @override
  bool get isConnected => true;
  @override
  bool get isLoadingContacts => false;
  @override
  bool get hasLoadedContacts => true;
  @override
  List<Contact> get contacts => known;
}

Contact _node(String name, int key, {bool favourite = false}) => Contact(
  publicKey: Uint8List.fromList(List.filled(32, key)),
  name: name,
  type: advTypeChat,
  flags: favourite ? contactFlagFavorite : 0,
  pathLength: 1,
  path: Uint8List.fromList([key]),
  lastSeen: DateTime.now().subtract(const Duration(hours: 1)),
);

void main() {
  late _Radio radio;
  late UiViewStateService viewState;
  late AppSettingsService settings;

  setUp(() async {
    FlutterLocalNotificationsPlatform.instance = _Notifications();
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    radio = _Radio();
    viewState = UiViewStateService();
    settings = AppSettingsService();
  });

  tearDown(() {
    radio.dispose();
    viewState.dispose();
    settings.dispose();
    PrefsManager.reset();
  });

  Future<void> pumpList(WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(420, 1200));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<MeshCoreConnector>.value(value: radio),
          ChangeNotifierProvider<UiViewStateService>.value(value: viewState),
          ChangeNotifierProvider<AppSettingsService>.value(value: settings),
        ],
        child: MaterialApp(
          theme: MeshTheme.dark(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const ContactsScreen(),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(milliseconds: 400));
  }

  testWidgets('only the copy of a favourite\'s name is marked', (tester) async {
    radio.known.addAll([
      _node('Marta', 1, favourite: true),
      // Cyrillic "а" in place of the Latin letters.
      _node('Mаrtа', 2),
      _node('Alice', 3),
    ]);
    await pumpList(tester);
    expect(find.text('Name looks like Marta'), findsOneWidget);
    expect(find.byKey(const ValueKey('contact-lookalike')), findsOneWidget);
  });

  testWidgets('nothing is marked without a favourite', (tester) async {
    radio.known.addAll([_node('Marta', 1), _node('Mаrtа', 2)]);
    await pumpList(tester);
    expect(find.textContaining('looks like'), findsNothing);
    expect(find.byKey(const ValueKey('contact-lookalike')), findsNothing);
  });

  testWidgets('the chat banner names both radios', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: LookalikeBanner(
            contact: _node('Mаrtа', 2),
            trusted: _node('Marta', 1, favourite: true),
          ),
        ),
      ),
    );
    expect(find.byKey(const ValueKey('lookalike-banner')), findsOneWidget);
    expect(find.text('Name looks like Marta'), findsOneWidget);
    expect(
      find.textContaining('is a different radio from Marta'),
      findsOneWidget,
    );
  });
}
