import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/models/bot_replies.dart';
import 'package:meshcore_open/models/bot_settings.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/services/bot_engine.dart';

final _sam = Contact(
  publicKey: Uint8List.fromList(List.generate(32, (i) => i + 1)),
  name: 'Sam',
  type: advTypeChat,
  pathLength: -1,
  path: Uint8List(0),
  lastSeen: DateTime.now(),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final now = DateTime.utc(2026, 11, 29, 12);

  group('signal', () {
    test('reports the last hop SNR and hops', () {
      expect(signalReply(-4.5, 2), '📶 SNR -4.5 dB on the last hop; 2 hops.');
      expect(signalReply(7.25, 0), '📶 SNR 7.3 dB on the last hop; direct.');
      expect(signalReply(1, 1), '📶 SNR 1.0 dB on the last hop; 1 hop.');
    });

    test('says so when the radio did not report a signal', () {
      expect(
        signalReply(null, 3),
        '📶 Signal not reported by my radio; 3 hops.',
      );
    });

    test('fits a bot reply', () {
      expect(isValidBotResponse(signalReply(-20.25, 63)), isTrue);
    });

    test('direct messages carry the SNR byte from V3 frames', () {
      final radio = MeshCoreConnector()..debugSetContacts([_sam]);
      final message = radio.parseContactMessageForTest(
        Uint8List.fromList([
          respCodeContactMsgRecvV3,
          0xEE, // -18 quarter dB = -4.5 dB
          0, 0, // reserved
          ..._sam.publicKey.sublist(0, 6),
          2, // path length
          txtTypePlain,
          0, 0, 0, 0,
          ...utf8.encode('signal'),
          0,
        ]),
      );
      expect(message?.snr, -4.5);
      radio.dispose();
    });

    test('channel messages carry the SNR byte from V3 frames', () {
      final message = ChannelMessage.fromFrame(
        Uint8List.fromList([
          respCodeChannelMsgRecvV3,
          0x1C, // 28 quarter dB = 7 dB
          0, // flags: no path bytes
          0, // reserved
          0, // channel
          1, // one hop, 1 byte hashes
          txtTypePlain,
          0, 0, 0, 0,
          ...utf8.encode('Sam: signal'),
          0,
        ]),
      );
      expect(message?.snr, 7.0);
      expect(message?.text, 'signal');
    });
  });

  group('dist', () {
    test('gives distance in miles and km and a compass direction', () {
      // About 11.1 km due north.
      expect(
        distReply(35.0, -80.0, 35.1, -80.0),
        '📍 You are 6.9 mi (11 km) N of me.',
      );
      expect(distReply(35.0, -80.0, 35.0, -79.99), contains(' E of me'));
      expect(distReply(35.0, -80.0, 34.9, -80.1), contains(' SW of me'));
    });

    test('says when the sender is right there', () {
      expect(
        distReply(35.0, -80.0, 35.0001, -80.0),
        '📍 You are right next to me.',
      );
    });

    test('fits a bot reply', () {
      expect(isValidBotResponse(distReply(35, -80, -35, 100)), isTrue);
    });

    String? ask(String text, {bool share = true, bool channel = false}) =>
        BotEngine().reply(
          settings: BotSettings(enabled: true, shareLocation: share),
          messageId: text,
          sender: 'alice',
          text: text,
          timestamp: now,
          now: now,
          commandResponses: {'dist': 'far', 'where': 'here'},
          channel: channel,
        );

    test('only answers when location replies are allowed', () {
      expect(ask('dist'), endsWith('far'));
      expect(ask('dist', share: false), isNull);
    });

    test('never answers in a channel', () {
      expect(ask('dist', channel: true), isNull);
      expect(ask('where', channel: true), isNull);
    });
  });

  group('settings', () {
    test('signal is on by default', () {
      expect(BotSettings().commands, contains('signal'));
    });

    test('older saved settings get signal switched on', () {
      final old = BotSettings.fromJson({
        'enabled': true,
        'commands': ['!ping', '!info'],
      });
      expect(old.commands, {'ping', 'info', 'signal'});
    });

    test('turning signal off survives a save', () {
      final off = BotSettings(commands: {'ping'});
      final back = BotSettings.fromJson(
        jsonDecode(jsonEncode(off.toJson())) as Map<String, dynamic>,
      );
      expect(back.commands, {'ping'});
    });
  });
}
