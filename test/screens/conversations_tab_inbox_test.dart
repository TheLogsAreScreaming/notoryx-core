import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/screens/conversations_tab_screen.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Radio extends MeshCoreConnector {
  _Radio(this.joined, {this.mutedIndex});
  final int? mutedIndex;
  final List<Channel> joined;
  @override
  bool get isConnected => true;
  @override
  List<Channel> get channels => joined;
  @override
  List<ChannelMessage> getChannelMessages(Channel channel) => channel.index == 1
      ? [ChannelMessage.outgoing('net at eight', 'Me', 1)]
      : const [];
  @override
  int getUnreadCountForChannel(Channel channel) => channel.index == 2 ? 3 : 0;
  @override
  bool isChannelMuted(Channel channel) => channel.index == mutedIndex;
}

Channel _channel(int i, String tag) =>
    Channel(index: i, name: '#$tag', psk: Channel.derivePskFromHashtag(tag));

void main() {
  testWidgets('channels sit in the Chats list and Unread narrows it', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    final radio = _Radio([_channel(1, 'local'), _channel(2, 'weather')]);
    addTearDown(radio.dispose);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<MeshCoreConnector>.value(value: radio),
          ChangeNotifierProvider<AppSettingsService>(
            create: (_) => AppSettingsService(),
          ),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ConversationsTabScreen(),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('#local'), findsOneWidget);
    expect(find.text('You: net at eight'), findsOneWidget);
    expect(find.text('#weather'), findsOneWidget);
    expect(find.text('Unread · 1'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('chats-filter-unread')));
    await tester.pump();
    expect(find.text('#local'), findsNothing);
    expect(find.text('#weather'), findsOneWidget);

    // A long press on a channel offers edit, notifications and delete.
    await tester.longPress(find.text('#weather'));
    await tester.pumpAndSettle();
    expect(find.text('Edit channel'), findsOneWidget);
    expect(find.text('Delete channel'), findsOneWidget);
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    // The title bar + opens Add Channel without leaving Chats.
    await tester.tap(find.byKey(const ValueKey('chats-add-channel')));
    await tester.pumpAndSettle();
    expect(find.text('Add Channel'), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a muted channel shows a dimmed count and is not unread', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    final radio = _Radio([
      _channel(1, 'local'),
      _channel(2, 'weather'),
    ], mutedIndex: 2);
    addTearDown(radio.dispose);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<MeshCoreConnector>.value(value: radio),
          ChangeNotifierProvider<AppSettingsService>(
            create: (_) => AppSettingsService(),
          ),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ConversationsTabScreen(),
        ),
      ),
    );
    await tester.pump();

    // Its count stays on the row, marked muted, but nothing is unread.
    expect(find.text('#weather'), findsOneWidget);
    expect(find.byKey(const ValueKey('inbox-muted-count')), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    expect(find.text('Unread · 1'), findsNothing);

    await tester.tap(find.byKey(const ValueKey('chats-filter-unread')));
    await tester.pump();
    expect(find.text('#weather'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  Future<void> pumpChats(WidgetTester tester, _Radio radio) async {
    addTearDown(radio.dispose);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<MeshCoreConnector>.value(value: radio),
          ChangeNotifierProvider<AppSettingsService>(
            create: (_) => AppSettingsService(),
          ),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ConversationsTabScreen(),
        ),
      ),
    );
    await tester.pump();
  }

  double top(WidgetTester tester, String text) =>
      tester.getTopLeft(find.text(text)).dy;

  testWidgets('a pin moves a chat to the top and is remembered', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    await pumpChats(
      tester,
      _Radio([_channel(1, 'local'), _channel(2, 'weather')]),
    );
    // #local has a message, so it starts above the quiet #weather.
    expect(top(tester, '#local'), lessThan(top(tester, '#weather')));
    expect(find.byKey(const ValueKey('inbox-pinned')), findsNothing);

    // Pin from the long press sheet.
    await tester.longPress(find.text('#weather'));
    await tester.pumpAndSettle();
    expect(find.text('Mark as read'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('chat-action-pin')));
    await tester.pumpAndSettle();
    expect(top(tester, '#weather'), lessThan(top(tester, '#local')));
    expect(find.byKey(const ValueKey('inbox-pinned')), findsOneWidget);
    expect(PrefsManager.instance.getStringList('pinned_chats_'), ['ch_2']);

    // A swipe toward the start unpins it again.
    await tester.drag(find.text('#weather'), const Offset(-500, 0));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('inbox-pinned')), findsNothing);
    expect(top(tester, '#local'), lessThan(top(tester, '#weather')));
    expect(tester.takeException(), isNull);
  });

  testWidgets('search finds text inside messages', (tester) async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    await pumpChats(
      tester,
      _Radio([_channel(1, 'local'), _channel(2, 'weather')]),
    );
    await tester.tap(find.byIcon(Icons.search));
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'eight');
    await tester.pump();
    // No conversation is named "eight", but a message in #local says it.
    expect(find.text('IN MESSAGES'), findsOneWidget);
    expect(find.text('#local'), findsOneWidget);
    expect(find.text('You: net at eight'), findsOneWidget);
    expect(find.text('#weather'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('an unsent draft shows on its row', (tester) async {
    SharedPreferences.setMockInitialValues({'draft__ch_1': 'on my way'});
    PrefsManager.reset();
    await PrefsManager.initialize();
    await pumpChats(
      tester,
      _Radio([_channel(1, 'local'), _channel(2, 'weather')]),
    );
    expect(find.text('Draft: on my way'), findsOneWidget);
    expect(find.text('You: net at eight'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
