import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/services/image_chunk_transport.dart'
    show respCodeChannelDataRecv;
import 'package:meshcore_open/services/open_check_in.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The format's published example: "I'm safe" from "Basecamp" with a
/// position and the note "At home, power is out".
const _exampleHex =
    '01010101f9a3c086fd6a0102030405ff'
    'b861fe01cce251f908426173656361'
    '6d704174'
    '20686f6d652c20706f776572206973206f7574';

Uint8List _hex(String hex) => Uint8List.fromList([
  for (var i = 0; i < hex.length; i += 2)
    int.parse(hex.substring(i, i + 2), radix: 16),
]);

/// A version 1 check-in payload.
Uint8List _payload({
  int status = 1,
  int id = 0xA3F9,
  int sentAt = 1795000000,
  String name = 'Basecamp',
  String note = '',
  bool location = false,
  int latitude = 33448376,
  int longitude = -112074036,
}) {
  final header = ByteData(16)
    ..setUint8(0, 1)
    ..setUint8(1, 1)
    ..setUint8(2, status)
    ..setUint8(3, location ? 1 : 0)
    ..setUint16(4, id, Endian.little)
    ..setUint32(6, sentAt, Endian.little);
  final position = ByteData(8)
    ..setInt32(0, latitude, Endian.little)
    ..setInt32(4, longitude, Endian.little);
  final nameBytes = utf8.encode(name);
  return Uint8List.fromList([
    ...header.buffer.asUint8List().sublist(0, 10),
    1,
    2,
    3,
    4,
    5,
    0xFF,
    if (location) ...position.buffer.asUint8List(),
    nameBytes.length,
    ...nameBytes,
    ...utf8.encode(note),
  ]);
}

/// `[0x1B][snr×4][reserved 2][channel][path_len][type u16 LE][len][payload]`
List<int> _dataFrame(Uint8List payload, {int channel = 2, int type = 0xFF46}) =>
    [
      respCodeChannelDataRecv,
      20,
      0,
      0,
      channel,
      2,
      type & 0xFF,
      type >> 8,
      payload.length,
      ...payload,
    ];

/// A V3 channel text frame with no path.
List<int> _textFrame(String text, {int channel = 2, required int timestamp}) {
  final stamp = ByteData(4)..setUint32(0, timestamp, Endian.little);
  return [
    respCodeChannelMsgRecvV3,
    20,
    0,
    0,
    channel,
    0,
    txtTypePlain,
    ...stamp.buffer.asUint8List(),
    ...utf8.encode(text),
    0,
  ];
}

void main() {
  group('decode', () {
    test('reads the published example', () {
      final c = OpenCheckIn.decode(_hex(_exampleHex))!;
      expect(c.id, 0xA3F9);
      expect(c.status, OpenCheckInStatus.safe);
      expect(c.sentAt, 1795000000);
      expect(c.senderPrefixHex, '0102030405ff');
      expect(c.latitude, closeTo(33.448376, 1e-9));
      expect(c.longitude, closeTo(-112.074036, 1e-9));
      expect(c.name, 'Basecamp');
      expect(c.note, 'At home, power is out');
      expect(
        c.text,
        "CHECK-IN: I'm safe. At home, power is out | "
        '33.448376,-112.074036 [fs:a3f9]',
      );
    });

    test('without a position the text is the text twin exactly', () {
      final c = OpenCheckIn.decode(
        _payload(status: 2, note: 'Leg hurt', id: 0x00B1),
      )!;
      expect(c.hasLocation, isFalse);
      expect(c.text, 'CHECK-IN: Need help. Leg hurt [fs:00b1]');
      expect(
        OpenCheckIn.decode(_payload(status: 4))!.text,
        'CHECK-IN: At the meeting point. [fs:a3f9]',
      );
    });

    test('a missing name falls back to the key prefix', () {
      expect(
        OpenCheckIn.decode(_payload(name: ''))!.displayName,
        '0102030405ff',
      );
    });

    test('ignores what it cannot trust', () {
      final good = _payload(location: true, note: 'ok');
      Uint8List changed(int index, int value) =>
          Uint8List.fromList(good)..[index] = value;

      expect(OpenCheckIn.decode(good), isNotNull);
      expect(OpenCheckIn.decode(changed(0, 2)), isNull, reason: 'version');
      expect(OpenCheckIn.decode(changed(1, 2)), isNull, reason: 'kind');
      expect(OpenCheckIn.decode(changed(2, 9)), isNull, reason: 'status');
      expect(OpenCheckIn.decode(changed(24, 25)), isNull, reason: 'name');
      expect(OpenCheckIn.decode(_payload(id: 0)), isNull, reason: 'id 0');
      expect(
        OpenCheckIn.decode(_payload(location: true, latitude: 90000001)),
        isNull,
        reason: 'latitude',
      );
      expect(
        OpenCheckIn.decode(_payload(location: true, longitude: -180000001)),
        isNull,
        reason: 'longitude',
      );
      for (var cut = 0; cut < 25; cut++) {
        expect(
          OpenCheckIn.decode(good.sublist(0, cut)),
          isNull,
          reason: 'cut to $cut bytes',
        );
      }
    });

    test('a note past 80 bytes is cut, and bad UTF-8 does not throw', () {
      final long = OpenCheckIn.decode(_payload(note: 'x' * 120))!;
      expect(long.note.length, 80);
      final bad = Uint8List.fromList([..._payload(), 0xFF, 0xFE]);
      expect(OpenCheckIn.decode(bad), isNotNull);
    });

    test('a clock far from now counts as now', () {
      final now = DateTime(2026, 12, 3, 12);
      final near = now.subtract(const Duration(minutes: 5));
      expect(
        OpenCheckIn.decode(
          _payload(sentAt: near.millisecondsSinceEpoch ~/ 1000),
        )!.timestamp(now),
        near,
      );
      expect(OpenCheckIn.decode(_payload(sentAt: 0))!.timestamp(now), now);
    });
  });

  group('twin', () {
    final at = DateTime(2026, 12, 3, 12);
    ChannelMessage post(String text, {DateTime? when, bool mine = false}) =>
        ChannelMessage(
          senderName: 'Ann',
          text: text,
          timestamp: when ?? at,
          isOutgoing: mine,
          channelIndex: 2,
        );

    test('reads the id only from a check-in text', () {
      expect(checkInTwinId("CHECK-IN: I'm safe. [fs:a3f9]"), 0xA3F9);
      expect(checkInTwinId('see [fs:a3f9]'), isNull);
      expect(checkInTwinId("CHECK-IN: I'm safe."), isNull);
      expect(checkInTwinId("CHECK-IN: I'm safe. [fs:0000]"), isNull);
    });

    test('pairs the same id inside the window only', () {
      final twin = post("CHECK-IN: I'm safe. [fs:a3f9]");
      expect(findCheckInTwin([twin], 0xA3F9, at), same(twin));
      expect(findCheckInTwin([twin], 0xA3F8, at), isNull);
      expect(
        findCheckInTwin([twin], 0xA3F9, at.add(const Duration(hours: 2))),
        isNull,
      );
      expect(
        findCheckInTwin(
          [post("CHECK-IN: I'm safe. [fs:a3f9]", mine: true)],
          0xA3F9,
          at,
        ),
        isNull,
      );
    });
  });

  group('connector', () {
    TestWidgetsFlutterBinding.ensureInitialized();

    final channel = Channel(
      index: 2,
      name: 'Family',
      psk: Uint8List.fromList(List.filled(16, 7)),
    );
    late MeshCoreConnector connector;
    late int now;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      PrefsManager.reset();
      await PrefsManager.initialize();
      connector = MeshCoreConnector()..debugSetChannels([channel]);
      now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    });

    List<ChannelMessage> posts() => connector.getChannelMessages(channel);

    test('a check-in datagram becomes a post in its channel', () {
      connector.handleFrameForTest(
        _dataFrame(_payload(sentAt: now, note: 'At home', location: true)),
      );
      expect(posts(), hasLength(1));
      expect(posts().single.senderName, 'Basecamp');
      expect(
        posts().single.text,
        "CHECK-IN: I'm safe. At home | 33.448376,-112.074036 [fs:a3f9]",
      );
      expect(posts().single.isOutgoing, isFalse);
      expect(posts().single.signature, ChannelSignature.none);
    });

    test('the text twin after the datagram is not shown again', () {
      connector.handleFrameForTest(
        _dataFrame(_payload(sentAt: now, note: 'At home')),
      );
      connector.handleFrameForTest(
        _textFrame(
          "Base Radio: CHECK-IN: I'm safe. At home [fs:a3f9]",
          timestamp: now,
        ),
      );
      expect(posts(), hasLength(1));
      expect(posts().single.senderName, 'Basecamp');
    });

    test('the datagram after its text twin only adds the position', () {
      connector.handleFrameForTest(
        _textFrame(
          "Base Radio: CHECK-IN: I'm safe. At home [fs:a3f9]",
          timestamp: now,
        ),
      );
      connector.handleFrameForTest(
        _dataFrame(_payload(sentAt: now, note: 'At home', location: true)),
      );
      expect(posts(), hasLength(1));
      expect(posts().single.senderName, 'Base Radio');
      expect(posts().single.text, contains('33.448376,-112.074036'));
    });

    test('another check-in with a new id is its own post', () {
      connector.handleFrameForTest(_dataFrame(_payload(sentAt: now)));
      connector.handleFrameForTest(
        _dataFrame(_payload(sentAt: now, id: 0x0102, status: 3)),
      );
      expect(posts(), hasLength(2));
    });

    test('a malformed or foreign datagram shows nothing', () {
      connector.handleFrameForTest(
        _dataFrame(Uint8List.fromList(List.filled(30, 9))),
      );
      connector.handleFrameForTest(
        _dataFrame(_payload(sentAt: now), type: 0xFF47),
      );
      expect(posts(), isEmpty);
    });
  });
}
