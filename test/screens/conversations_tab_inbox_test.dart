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
}
