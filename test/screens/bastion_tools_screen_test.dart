import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/screens/bastion_tools_screen.dart';
import 'package:meshcore_open/screens/field_guide_screen.dart';

Future<void> _pump(WidgetTester tester, {double textScale = 1}) async {
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
      home: const BastionToolsScreen(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('specialist tools wait behind Show all', (tester) async {
    await _pump(tester);
    final list = find.byType(Scrollable).last;
    final button = find.byKey(const ValueKey('tools-show-all'));
    await tester.scrollUntilVisible(button, 300, scrollable: list);
    expect(find.textContaining('Show all tools ('), findsOneWidget);

    await tester.ensureVisible(button);
    await tester.pumpAndSettle();
    await tester.tap(button);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Show fewer tools'),
      300,
      scrollable: list,
    );
    expect(find.textContaining('Show all tools ('), findsNothing);
  });

  testWidgets('search finds a specialist tool without Show all', (
    tester,
  ) async {
    await _pump(tester);
    await tester.enterText(find.byType(TextField), 'path graph');
    await tester.pumpAndSettle();
    expect(find.text('Path graph'), findsOneWidget);
  });

  testWidgets('search finds the channel directory', (tester) async {
    await _pump(tester);
    await tester.enterText(find.byType(TextField), 'channel dir');
    await tester.pumpAndSettle();
    expect(find.text('Channel directory'), findsOneWidget);
  });

  testWidgets('search finds the message filter and App Settings', (
    tester,
  ) async {
    await _pump(tester);
    expect(find.text('Message filter'), findsNothing);
    await tester.enterText(find.byType(TextField), 'filter');
    await tester.pumpAndSettle();
    expect(find.text('Message filter'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'spam');
    await tester.pumpAndSettle();
    expect(find.text('Message filter'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'notifications');
    await tester.pumpAndSettle();
    expect(find.text('App Settings'), findsOneWidget);
  });

  testWidgets('search ignores case and edge whitespace and clears', (
    tester,
  ) async {
    await _pump(tester);
    await tester.enterText(
      find.byKey(const ValueKey('tools-search')),
      '  BACKUP  ',
    );
    await tester.pumpAndSettle();
    expect(find.text('Encrypted backup'), findsOneWidget);
    expect(find.text('Settings'), findsNothing);
    expect(find.text('In the field'), findsNothing);
    await tester.tap(find.byTooltip('Clear'));
    await tester.pumpAndSettle();
    expect(find.text('Settings'), findsOneWidget);
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      isEmpty,
    );
  });

  testWidgets('search includes descriptions and shows empty state', (
    tester,
  ) async {
    await _pump(tester);
    await tester.enterText(find.byType(TextField), 'optional chat history');
    await tester.pumpAndSettle();
    expect(find.text('Encrypted backup'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'no-such-tool-xyz');
    await tester.pumpAndSettle();
    expect(find.text('No tools match your search.'), findsOneWidget);
    expect(find.text('App & settings'), findsNothing);
    await tester.tap(find.byTooltip('Clear'));
    await tester.pumpAndSettle();
    expect(find.text('No tools match your search.'), findsNothing);
  });

  testWidgets('filtered action opens its original route and retains query', (
    tester,
  ) async {
    await _pump(tester);
    await tester.enterText(find.byType(TextField), 'Field guide');
    await tester.pumpAndSettle();
    // find.text also matches the query in the search field; tap the row.
    await tester.tap(
      find.byWidgetPredicate((w) => w is Text && w.data == 'Field guide'),
    );
    await tester.pumpAndSettle();
    expect(find.byType(FieldGuideScreen), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      'Field guide',
    );
    expect(find.text('Settings'), findsNothing);
  });

  testWidgets('search results fit narrow screens with large text', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await _pump(tester, textScale: 2);
    await tester.enterText(find.byType(TextField), 'backup');
    await tester.pumpAndSettle();
    expect(find.text('Encrypted backup'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Bot Mode is listed and found by search', (tester) async {
    await _pump(tester);
    expect(find.text('Bot Mode'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'weather alerts');
    await tester.pumpAndSettle();
    expect(find.text('Bot Mode'), findsOneWidget);
  });

  testWidgets('Background is found by search but not listed', (tester) async {
    await _pump(tester);
    expect(find.text('Background'), findsNothing);
    await tester.enterText(find.byType(TextField), 'background');
    await tester.pumpAndSettle();
    expect(find.text('Background'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'gradient');
    await tester.pumpAndSettle();
    expect(find.text('Background'), findsOneWidget);
  });
}
