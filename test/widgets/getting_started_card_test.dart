import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/screens/team_config_screen.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/widgets/getting_started_card.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeConnector extends MeshCoreConnector {
  _FakeConnector({
    this.connected = false,
    this.joined = const [],
    this.sent = const [],
  });
  final bool connected;
  final List<Channel> joined;
  final List<ChannelMessage> sent;
  @override
  List<ChannelMessage> getChannelMessages(Channel channel) => sent;
  @override
  bool get isConnected => connected;
  @override
  List<Channel> get channels => joined;
}

Channel _channel(int i, String tag) =>
    Channel(index: i, name: '#$tag', psk: Channel.derivePskFromHashtag(tag));

Future<void> _pump(
  WidgetTester tester,
  _FakeConnector connector, {
  Map<String, Object> prefs = const {},
}) async {
  SharedPreferences.setMockInitialValues(prefs);
  PrefsManager.reset();
  await PrefsManager.initialize();
  addTearDown(connector.dispose);
  await tester.pumpWidget(
    ChangeNotifierProvider<MeshCoreConnector>.value(
      value: connector,
      child: const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: GettingStartedCard()),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  test('progress counts finished steps', () {
    const p = GettingStartedProgress(
      connected: true,
      joinedChannels: false,
      tested: true,
    );
    expect(p.done, 2);
    expect(p.complete, isFalse);
  });

  testWidgets('a new install sees all three steps to do', (tester) async {
    await _pump(tester, _FakeConnector());
    expect(find.text('Getting started: 0 of 3'), findsOneWidget);
    expect(find.text('Connect your radio'), findsOneWidget);
    expect(find.text('Join your local channels'), findsOneWidget);
    expect(find.text('Send a test message'), findsOneWidget);
  });

  testWidgets('connecting is remembered after the radio drops', (tester) async {
    await _pump(
      tester,
      _FakeConnector(connected: true, joined: [_channel(0, 'a')]),
    );
    expect(find.text('Getting started: 1 of 3'), findsOneWidget);
    expect(
      PrefsManager.instance.getBool(GettingStartedCard.connectedKey),
      isTrue,
    );
  });

  testWidgets('it goes away when everything is done', (tester) async {
    await _pump(
      tester,
      _FakeConnector(
        connected: true,
        joined: [
          _channel(0, 'a'),
          _channel(1, 'b'),
          Channel(index: 2, name: '', psk: Uint8List(16)),
        ],
      ),
      prefs: {GettingStartedCard.testedKey: true},
    );
    expect(find.textContaining('Getting started'), findsNothing);
  });

  testWidgets('dismissing hides it for good', (tester) async {
    await _pump(tester, _FakeConnector());
    await tester.tap(find.byKey(const ValueKey('getting-started-dismiss')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Getting started'), findsNothing);
    expect(
      PrefsManager.instance.getBool(GettingStartedCard.dismissedKey),
      isTrue,
    );
  });

  testWidgets('the team code shortcut opens Team setup on Receive', (
    tester,
  ) async {
    await _pump(tester, _FakeConnector());
    await tester.tap(find.byKey(const ValueKey('getting-started-team-code')));
    await tester.pumpAndSettle();
    expect(find.byType(TeamConfigScreen), findsOneWidget);
    expect(find.byIcon(Icons.file_open_outlined), findsOneWidget);
  });

  testWidgets('a message already sent on a channel counts as the test', (
    tester,
  ) async {
    await _pump(
      tester,
      _FakeConnector(
        connected: true,
        joined: [_channel(1, 'a')],
        sent: [ChannelMessage.outgoing('test', 'Me', 1)],
      ),
    );
    expect(find.text('Getting started: 2 of 3'), findsOneWidget);
    expect(PrefsManager.instance.getBool(GettingStartedCard.testedKey), isTrue);
  });
}
