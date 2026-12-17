// Old contacts are removed from the radio automatically only when the user
// turned the setting on, and never favorites or chats still in use.
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/models/app_settings.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/contact_table_health.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _now = DateTime.now();

Contact _node(
  int n, {
  required int heardDaysAgo,
  bool favorite = false,
  int? messagedDaysAgo,
}) => Contact(
  publicKey: Uint8List.fromList(List.filled(32, n)),
  name: 'Node $n',
  type: advTypeChat,
  pathLength: 0,
  path: Uint8List(0),
  flags: favorite ? contactFlagFavorite : 0,
  lastSeen: _now.subtract(Duration(days: heardDaysAgo)),
  lastMessageAt: messagedDaysAgo == null
      ? null
      : _now.subtract(Duration(days: messagedDaysAgo)),
);

class _Radio extends MeshCoreConnector {
  final List<Uint8List> sent = [];

  @override
  bool get isConnected => true;

  @override
  Future<void> sendFrame(
    Uint8List data, {
    String? channelSendQueueId,
    bool expectsGenericAck = false,
    bool waitForGenericAck = false,
  }) async {
    sent.add(data);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('contactsToAutoRemove', () {
    final contacts = [
      _node(1, heardDaysAgo: 40),
      _node(2, heardDaysAgo: 40, favorite: true),
      _node(3, heardDaysAgo: 5),
      _node(4, heardDaysAgo: 40, messagedDaysAgo: 2),
      _node(5, heardDaysAgo: 40),
    ];

    test('off removes nothing', () {
      expect(contactsToAutoRemove(contacts, _now, 0), isEmpty);
    });

    test('keeps favorites, recent nodes and chats in use', () {
      final names = contactsToAutoRemove(contacts, _now, 30).map((c) => c.name);
      expect(names, ['Node 1', 'Node 5']);
    });

    test('keeps a contact with unread messages', () {
      final names = contactsToAutoRemove(
        contacts,
        _now,
        30,
        hasUnread: (c) => c.name == 'Node 5',
      ).map((c) => c.name);
      expect(names, ['Node 1']);
    });

    test('keeps a contact whose last heard time is unknown', () {
      final unknown = Contact(
        publicKey: Uint8List.fromList(List.filled(32, 9)),
        name: 'Node 9',
        type: advTypeChat,
        pathLength: 0,
        path: Uint8List(0),
        lastSeen: DateTime.fromMillisecondsSinceEpoch(0),
      );
      expect(contactsToAutoRemove([unknown], _now, 7), isEmpty);
    });

    test('a longer period removes fewer', () {
      expect(contactsToAutoRemove(contacts, _now, 90), isEmpty);
    });
  });

  group('autoRemoveOldNodes', () {
    late AppSettingsService settings;
    late _Radio radio;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      PrefsManager.reset();
      await PrefsManager.initialize();
      settings = AppSettingsService();
      await settings.loadSettings();
      radio = _Radio()
        ..debugUseChannelStore('aabbccddeeff00112233', settings)
        ..debugSetContacts([
          _node(1, heardDaysAgo: 40),
          _node(2, heardDaysAgo: 40, favorite: true),
          _node(3, heardDaysAgo: 5),
        ]);
    });

    tearDown(() => radio.dispose());

    test('is off by default and removes nothing', () async {
      expect(AppSettings().autoRemoveOldNodesDays, 0);
      expect(await radio.autoRemoveOldNodes(), 0);
      expect(radio.contacts, hasLength(3));
      expect(radio.sent, isEmpty);
    });

    test('removes only old non-favorites from the radio', () async {
      await settings.setAutoRemoveOldNodesDays(30);
      expect(await radio.autoRemoveOldNodes(), 1);
      expect(radio.contacts.map((c) => c.name), ['Node 2', 'Node 3']);
      expect(radio.sent, hasLength(1));
    });

    test('the setting survives a save and load', () async {
      await settings.setAutoRemoveOldNodesDays(14);
      final again = AppSettings.fromJson(settings.settings.toJson());
      expect(again.autoRemoveOldNodesDays, 14);
    });
  });
}
