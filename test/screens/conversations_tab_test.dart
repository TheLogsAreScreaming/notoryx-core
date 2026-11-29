import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/message.dart';
import 'package:meshcore_open/screens/conversations_tab_screen.dart';

Contact _contact(String name, int seed, {int type = advTypeChat}) => Contact(
  publicKey: Uint8List.fromList(List.filled(32, seed)),
  name: name,
  type: type,
  pathLength: -1,
  path: Uint8List(0),
  lastSeen: DateTime.utc(2026, 11, 29, 12),
);

Message _msg(Contact from, int minute, {bool cli = false}) => Message(
  senderKey: from.publicKey,
  text: 'hi',
  timestamp: DateTime.utc(2026, 11, 28, 9, minute),
  isOutgoing: false,
  isCli: cli,
);

void main() {
  final sam = _contact('Sam', 1);
  final alex = _contact('Alex', 2);
  final quiet = _contact('Quiet', 3);
  final repeater = _contact('Hill Repeater', 4, type: advTypeRepeater);
  final room = _contact('Hill Room', 5, type: advTypeRoom);
  final managed = _contact('Managed Repeater', 6, type: advTypeRepeater);
  final all = [quiet, repeater, sam, room, managed, alex];

  final messages = {
    sam.publicKeyHex: [_msg(sam, 5)],
    alex.publicKeyHex: [_msg(alex, 30)],
    managed.publicKeyHex: [_msg(managed, 50, cli: true)],
  };

  List<String> names({
    String search = '',
    Map<String, int> unread = const {},
    Map<String, List<Message>>? withMessages,
  }) {
    final shown = conversationContacts(
      contacts: all,
      messagesOf: (c) => (withMessages ?? messages)[c.publicKeyHex] ?? [],
      unreadOf: (c) => unread[c.publicKeyHex] ?? 0,
      search: search,
    );
    return [for (final c in shown) c.name];
  }

  test('only contacts you have exchanged messages with, newest first', () {
    expect(names(), ['Alex', 'Sam']);
  });

  test('a repeater or room shows once it has messages', () {
    final withRoom = {
      ...messages,
      room.publicKeyHex: [_msg(room, 45)],
    };
    expect(names(withMessages: withRoom), ['Hill Room', 'Alex', 'Sam']);
  });

  test('repeater CLI traffic alone does not open a chat', () {
    expect(names(), isNot(contains('Managed Repeater')));
    expect(lastChatMessage(messages[managed.publicKeyHex]!), isNull);
  });

  test('a contact with unread messages shows', () {
    expect(names(unread: {quiet.publicKeyHex: 2}), contains('Quiet'));
  });

  test('search also finds people not yet messaged, but not repeaters', () {
    expect(names(search: 'qui'), ['Quiet']);
    expect(names(search: 'hill'), isEmpty);
    expect(names(search: 'a'), ['Alex', 'Sam']);
  });
}
