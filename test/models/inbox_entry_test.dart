import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/inbox_entry.dart';

Contact _contact(String name, int seed) => Contact(
  publicKey: Uint8List.fromList(List.filled(32, seed)),
  name: name,
  type: advTypeChat,
  pathLength: -1,
  path: Uint8List(0),
  lastSeen: DateTime.utc(2026, 11, 29, 12),
);

Channel _channel(int i, String tag) =>
    Channel(index: i, name: '#$tag', psk: Channel.derivePskFromHashtag(tag));

DateTime _at(int minute) => DateTime.utc(2026, 11, 28, 9, minute);

String _name(InboxEntry e) => e.channel?.name ?? e.contact!.name;

void main() {
  final sam = InboxEntry.direct(_contact('Sam', 1), preview: 'hi', at: _at(5));
  final alex = InboxEntry.direct(
    _contact('Alex', 2),
    preview: 'yo',
    at: _at(40),
    unread: 2,
  );
  final found = InboxEntry.direct(_contact('Found', 3));
  final local = InboxEntry.channel(
    _channel(1, 'local'),
    preview: 'net at 8',
    sender: 'Pat',
    at: _at(20),
    unread: 4,
  );
  final quietB = InboxEntry.channel(_channel(2, 'beta'));
  final quietA = InboxEntry.channel(_channel(3, 'alpha'));

  List<String> names([InboxFilter filter = InboxFilter.all]) => [
    for (final e in sortInbox(
      directs: [sam, alex, found],
      channels: [local, quietB, quietA],
      filter: filter,
    ))
      _name(e),
  ];

  test('channels and direct chats mix, newest first, quiet ones last', () {
    expect(names(), ['Alex', '#local', 'Sam', '#alpha', '#beta', 'Found']);
  });

  test('unread keeps only conversations with unread messages', () {
    expect(names(InboxFilter.unread), ['Alex', '#local']);
  });

  test('direct and channels split the list', () {
    expect(names(InboxFilter.direct), ['Alex', 'Sam', 'Found']);
    expect(names(InboxFilter.channels), ['#local', '#alpha', '#beta']);
  });

  test('a muted channel keeps its count but is not unread', () {
    final muted = InboxEntry.channel(
      _channel(4, 'noisy'),
      preview: 'spam',
      at: _at(50),
      unread: 9,
      muted: true,
    );
    expect(muted.unread, 9);
    expect(muted.countsAsUnread, isFalse);
    expect(local.countsAsUnread, isTrue);
    final unread = sortInbox(
      directs: [sam, alex],
      channels: [local, muted],
      filter: InboxFilter.unread,
    ).map(_name);
    expect(unread, ['Alex', '#local']);
    // It still shows in the full list, in its place by time.
    expect(sortInbox(directs: [alex], channels: [muted]).map(_name), [
      '#noisy',
      'Alex',
    ]);
  });

  test('pinned conversations lead the list, each group newest first', () {
    final pinnedOld = InboxEntry.channel(
      _channel(5, 'net'),
      preview: 'old',
      at: _at(1),
      pinned: true,
    );
    final order = sortInbox(directs: [alex], channels: [local, pinnedOld]);
    expect(order.first.channel!.name, '#net');
    expect(order.first.pinId, 'ch_5');
    expect(order.length, 3);
  });

  test('message hits come newest first and stop at the limit', () {
    final hits = [
      for (var i = 0; i < 40; i++)
        InboxMessageHit(channel: _channel(1, 'local'), text: 'm$i', at: _at(i)),
    ];
    final newest = newestHits(hits);
    expect(newest.length, 30);
    expect(newest.first.text, 'm39');
  });
}
