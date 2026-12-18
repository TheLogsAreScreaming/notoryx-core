// The backup page offers "Save" and "Share" on Android, where the share
// sheet alone often has nowhere to save a file, and one button elsewhere.
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/screens/encrypted_backup_screen.dart';

Widget _app() => const MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: EncryptedBackupScreen(),
);

void main() {
  testWidgets('Android shows Save and Share', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    await tester.pumpWidget(_app());
    expect(find.byKey(const ValueKey('backup-save')), findsOneWidget);
    expect(find.byKey(const ValueKey('backup-share')), findsOneWidget);
    expect(find.text('Share backup'), findsOneWidget);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('other platforms keep the single button', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    await tester.pumpWidget(_app());
    expect(find.byKey(const ValueKey('backup-save')), findsOneWidget);
    expect(find.byKey(const ValueKey('backup-share')), findsNothing);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('a short passphrase is refused before anything is written', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    await tester.pumpWidget(_app());
    await tester.ensureVisible(find.byKey(const ValueKey('backup-save')));
    await tester.tap(find.byKey(const ValueKey('backup-save')));
    await tester.pump();
    expect(
      find.text('Use at least 12 characters and matching passphrases.'),
      findsOneWidget,
    );
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('the restore field leaves room under its heading', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_app());
    final heading = tester.getRect(find.text('Restore a backup'));
    final field = tester.getRect(
      find.byKey(const ValueKey('restore-passphrase')),
    );
    // The field's label floats above it once text is typed, so a gap is
    // needed or the label lands on the heading.
    expect(field.top - heading.bottom, greaterThanOrEqualTo(16));
  });
}
