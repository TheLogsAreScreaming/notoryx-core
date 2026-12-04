import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/widgets/home_quick_actions.dart';
import 'package:provider/provider.dart';

Uint8List _hex(String hex) => Uint8List.fromList([
  for (var i = 0; i < hex.length; i += 2)
    int.parse(hex.substring(i, i + 2), radix: 16),
]);

final _public = Channel(
  index: 2,
  name: 'Public',
  psk: _hex(Channel.publicChannelPsk),
);

class _FakeConnector extends MeshCoreConnector {
  _FakeConnector(this.joined);
  final List<Channel> joined;
  @override
  List<Channel> get channels => joined;
}

Future<void> _pump(WidgetTester tester, List<Channel> channels) async {
  final connector = _FakeConnector(channels);
  addTearDown(connector.dispose);
  await tester.pumpWidget(
    ChangeNotifierProvider<MeshCoreConnector>.value(
      value: connector,
      child: const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: HomeQuickActions()),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  test('finds the Public channel by its key, wherever it sits', () {
    final other = Channel(
      index: 0,
      name: '#test',
      psk: Channel.derivePskFromHashtag('test'),
    );
    final empty = Channel(index: 1, name: '', psk: Uint8List(16));
    expect(HomeQuickActions.publicChannel([other, empty, _public])?.index, 2);
    expect(HomeQuickActions.publicChannel([other, empty]), isNull);
  });

  testWidgets('shows Announce, Public and Nodes without overflowing', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pump(tester, [_public]);

    expect(find.text('Announce'), findsOneWidget);
    expect(find.text('Public'), findsOneWidget);
    expect(find.byKey(const ValueKey('home-quick-nodes')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('labels get most of each button on a phone', (tester) async {
    tester.view.physicalSize = const Size(411, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pump(tester, [_public]);

    // "Announce" needs about 68 px in the app font; wide side padding used
    // to leave it under 50 and cut it to "Annou".
    expect(tester.getSize(find.text('Announce')).width, greaterThan(70));
  });

  testWidgets('offers Channels when the radio has no Public channel', (
    tester,
  ) async {
    await _pump(tester, const []);
    expect(find.text('Channels'), findsOneWidget);
    expect(find.text('Public'), findsNothing);
  });

  testWidgets('Announce asks how far before sending', (tester) async {
    await _pump(tester, [_public]);
    await tester.tap(find.byKey(const ValueKey('home-quick-announce')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('advert-flood')), findsOneWidget);
  });
}
