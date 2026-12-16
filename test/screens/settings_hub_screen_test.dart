// The Settings page lists one row per group, and a group page shows only
// that group's settings, from both the radio and the app settings.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/settings_group.dart';
import 'package:meshcore_open/screens/settings_hub_screen.dart';
import 'package:meshcore_open/screens/settings_screen.dart';
import 'package:meshcore_open/services/app_debug_log_service.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/translation_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Radio extends MeshCoreConnector {
  @override
  bool get isConnected => true;
}

Widget _app(Widget home) => MultiProvider(
  providers: [
    ChangeNotifierProvider<MeshCoreConnector>(create: (_) => _Radio()),
    ChangeNotifierProvider(create: (_) => AppSettingsService()),
    ChangeNotifierProvider(create: (_) => AppDebugLogService()),
    ChangeNotifierProvider(
      create: (context) =>
          TranslationService(context.read<AppSettingsService>()),
    ),
  ],
  child: MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: home,
  ),
);

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    PackageInfo.setMockInitialValues(
      appName: 'test',
      packageName: 'test',
      version: '1.0.0',
      buildNumber: '1',
      buildSignature: '',
    );
  });

  testWidgets('lists every group, About and All settings', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(_app(const SettingsHubScreen()));
    await tester.pump();
    for (final title in [
      'Radio and node',
      'Chats and messages',
      'Location and sharing',
      'Notifications and battery',
      'Appearance and language',
      'Backup and export',
      'Diagnostics',
      'About',
      'All settings',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    handle.dispose();
  });

  testWidgets('a row opens its group page', (tester) async {
    await tester.pumpWidget(_app(const SettingsHubScreen()));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('settings-group-diagnostics')));
    await _settle(tester);
    expect(
      tester.widget<SettingsScreen>(find.byType(SettingsScreen)).group,
      SettingsGroup.diagnostics,
    );
  });

  testWidgets('a group page shows its settings from both screens only', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(420, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      _app(const SettingsScreen(group: SettingsGroup.diagnostics)),
    );
    await _settle(tester);
    // From the radio settings and from App Settings.
    expect(find.text('Companion Debug Log'), findsOneWidget);
    expect(find.text('App Debug Log'), findsOneWidget);
    // Other groups stay out.
    expect(find.text('Export all contacts to GPX'), findsNothing);
    expect(find.text('App Settings'), findsNothing);
  });
}
