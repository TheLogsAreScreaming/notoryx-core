// The Regions and directory page shows how many regions are saved and
// opens each of its three parts.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/screens/regions_directory_screen.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/storage/region_store.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  tearDown(PrefsManager.reset);

  Future<void> pump(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: MeshTheme.dark(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const RegionsDirectoryScreen(),
      ),
    );
    await tester.pump();
  }

  testWidgets('says None when no region is saved', (tester) async {
    await pump(tester);
    expect(find.text('Regions'), findsOneWidget);
    expect(find.text('None'), findsOneWidget);
    expect(find.text('Region setup'), findsOneWidget);
    expect(find.text('Channel directory'), findsOneWidget);
  });

  testWidgets('shows how many regions are saved', (tester) async {
    RegionStore().saveRegions(['alpha', 'bravo']);
    await pump(tester);
    expect(find.text('2 saved'), findsOneWidget);
    expect(find.text('None'), findsNothing);
  });

  testWidgets('meets the tap-target and label guidelines', (tester) async {
    final handle = tester.ensureSemantics();
    await pump(tester);
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    handle.dispose();
  });
}
