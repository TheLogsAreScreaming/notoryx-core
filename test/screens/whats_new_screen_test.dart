// The What's new page lists release notes and marks the installed version.
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/screens/whats_new_screen.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';

class _Notes extends CachingAssetBundle {
  final String? source;
  _Notes(this.source);

  @override
  Future<ByteData> load(String key) async {
    if (source == null || key != whatsNewAsset) throw FlutterError('missing');
    return ByteData.sublistView(utf8.encode(source!));
  }
}

const _notes = '''
[
  {"version": "2.0.0", "date": "2026-02-01", "new": ["Second thing"], "fixed": ["A bug"]},
  {"version": "1.0.0", "date": "2026-01-01", "new": ["First thing"]}
]
''';

void main() {
  Future<void> pump(WidgetTester tester, String? source) async {
    await tester.binding.setSurfaceSize(const Size(420, 1200));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        theme: MeshTheme.dark(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: WhatsNewScreen(bundle: _Notes(source), installedVersion: '1.0.0'),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
  }

  testWidgets('lists each version with its notes, newest first', (
    tester,
  ) async {
    await pump(tester, _notes);
    expect(find.text('Second thing'), findsOneWidget);
    expect(find.text('A bug'), findsOneWidget);
    expect(find.text('First thing'), findsOneWidget);
    expect(find.text('FIXED'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('2.0.0')).dy,
      lessThan(tester.getTopLeft(find.text('1.0.0')).dy),
    );
  });

  testWidgets('only the installed version is marked', (tester) async {
    await pump(tester, _notes);
    expect(find.text('Installed'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('whats-new-1.0.0')),
        matching: find.text('Installed'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('says so when the notes cannot be loaded', (tester) async {
    await pump(tester, null);
    expect(find.text('Release notes could not be loaded.'), findsOneWidget);
  });

  test('the bundled notes parse and start with the current version', () {
    final entries = parseWhatsNew(
      File('assets/whats_new.json').readAsStringSync(),
    );
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final version = RegExp(
      r'^version:\s*([^+\s]+)',
      multiLine: true,
    ).firstMatch(pubspec)!.group(1);
    expect(entries.first.version, version);
    for (final entry in entries) {
      expect(entry.added.length + entry.fixed.length, greaterThan(0));
    }
  });
}
