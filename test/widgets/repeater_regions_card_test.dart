import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/widgets/repeater_regions_card.dart';

void main() {
  late List<String> sent;
  late Map<String, String> replies;

  Future<void> pump(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SingleChildScrollView(
            child: RepeaterRegionsCard(
              send: (command) async {
                sent.add(command);
                return replies[command] ?? (throw 'timeout');
              },
              onAddRegion: () async {},
            ),
          ),
        ),
      ),
    );
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Finder region(String name) => find.byKey(ValueKey('region-$name'));
  bool isOn(WidgetTester tester, String name) =>
      tester.widget<SwitchListTile>(region(name)).value;
  final apply = find.byKey(const ValueKey('regions-apply'));
  final revert = find.byKey(const ValueKey('regions-revert'));

  setUp(() {
    sent = [];
    replies = {
      'region': '* F\n us F\n  us-va\n',
      'region denyf us': 'OK',
      'region allowf us-va': 'OK',
      'region save': 'OK',
    };
  });

  testWidgets('reads on request, then sends only what changed', (tester) async {
    await pump(tester);
    expect(sent, isEmpty);
    await tap(tester, find.text('Read regions'));
    expect(sent, ['region']);
    expect(isOn(tester, 'us'), isTrue);
    expect(isOn(tester, 'us-va'), isFalse);

    sent.clear();
    await tap(tester, region('us'));
    await tap(tester, region('us-va'));
    expect(sent, isEmpty);
    await tap(tester, apply);
    expect(sent, ['region denyf us', 'region allowf us-va', 'region save']);
    expect(isOn(tester, 'us'), isFalse);
    expect(tester.widget<FilledButton>(apply).onPressed, isNull);
  });

  testWidgets('revert puts the switches back without sending', (tester) async {
    await pump(tester);
    await tap(tester, find.text('Read regions'));
    sent.clear();
    await tap(tester, region('*'));
    expect(find.textContaining('whole area uses regions'), findsOneWidget);
    await tap(tester, revert);
    expect(isOn(tester, '*'), isTrue);
    expect(sent, isEmpty);
  });

  testWidgets('a refused change stays pending and is named', (tester) async {
    replies['region denyf us'] = 'Err - unknown region';
    await pump(tester);
    await tap(tester, find.text('Read regions'));
    await tap(tester, region('us'));
    await tap(tester, apply);
    expect(sent, isNot(contains('region save')));
    expect(find.textContaining('change to us.'), findsOneWidget);
    expect(tester.widget<FilledButton>(apply).onPressed, isNotNull);
  });

  testWidgets('a failed save is reported and can be retried', (tester) async {
    replies.remove('region save');
    await pump(tester);
    await tap(tester, find.text('Read regions'));
    await tap(tester, region('us'));
    await tap(tester, apply);
    expect(find.textContaining('not saved'), findsOneWidget);
    replies['region save'] = 'OK';
    sent.clear();
    await tap(tester, apply);
    expect(sent, ['region save']);
    expect(find.textContaining('not saved'), findsNothing);
  });

  testWidgets('a cut-off tree is completed from the name lists', (
    tester,
  ) async {
    replies['region'] = '* F\n us F\n  us-v';
    replies['region list allowed'] = '*,us';
    replies['region list denied'] = 'us-va';
    await pump(tester);
    await tap(tester, find.text('Read regions'));
    expect(isOn(tester, 'us-va'), isFalse);
    expect(find.textContaining('out of place'), findsOneWidget);
  });

  testWidgets('no reply and no region support are told apart', (tester) async {
    replies.remove('region');
    await pump(tester);
    await tap(tester, find.text('Read regions'));
    expect(find.text('No reply from the repeater.'), findsOneWidget);
    replies['region'] = 'Unknown command';
    await tap(tester, find.text('Read regions'));
    expect(find.textContaining("didn't return a region list"), findsOneWidget);
  });
}
