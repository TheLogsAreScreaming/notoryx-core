import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/field_ops.dart';
import 'package:meshcore_open/models/message.dart';
import 'package:meshcore_open/services/field_ops_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

Contact _person(int seed, String name) => Contact(
  publicKey: Uint8List.fromList(List.filled(32, seed)),
  name: name,
  type: advTypeChat,
  pathLength: -1,
  path: Uint8List(0),
  lastSeen: DateTime.now(),
);

class _Radio extends MeshCoreConnector {
  bool connected = true;
  final stream = StreamController<Message>.broadcast();

  /// Sends that leave a chat entry, as "name: text".
  final sent = <String>[];

  /// Sends that leave nothing in the app.
  final unrecorded = <String>[];
  final messages = <Message>[];
  final north = _person(7, 'North team');
  final south = _person(9, 'South team');
  final outsider = _person(11, 'Base camp');
  final team = Channel(
    index: 2,
    name: '#valley-team',
    psk: Uint8List.fromList(List.filled(16, 9)),
  );

  @override
  bool get isConnected => connected;
  @override
  bool get isLoadingContacts => false;
  @override
  List<Contact> get contacts => [north, south, outsider];
  @override
  List<Channel> get channels => [team];
  @override
  double? get selfLatitude => 46.5;
  @override
  double? get selfLongitude => 8.25;
  @override
  Stream<Message> get receivedDirectMessages => stream.stream;
  @override
  List<Message> getMessages(Contact c) => messages;

  @override
  Future<void> sendMessage(
    Contact contact,
    String text, {
    String? originalText,
    String? translatedLanguageCode,
    String? translationModelId,
  }) async {
    sent.add('${contact.name}: $text');
    messages.add(
      Message(
        senderKey: contact.publicKey,
        text: text,
        timestamp: DateTime.now(),
        isOutgoing: true,
      ),
    );
  }

  @override
  Future<void> sendChannelMessage(
    Channel channel,
    String text, {
    String? originalText,
    String? translatedLanguageCode,
    String? translationModelId,
    bool sign = false,
  }) async => sent.add('${channel.name}: $text');

  @override
  Future<void> sendUnrecordedMessage(Contact contact, String text) async =>
      unrecorded.add('${contact.name}: $text');

  @override
  Future<void> sendUnrecordedChannelMessage(
    Channel channel,
    String text,
  ) async => unrecorded.add('${channel.name}: $text');

  void hear(Contact from, String text) => stream.add(
    Message(
      senderKey: from.publicKey,
      text: text,
      timestamp: DateTime.now(),
      isOutgoing: false,
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final at = DateTime.utc(2026, 10, 16, 14, 5);

  group('status words', () {
    test('Need help and Pick me up are check-in choices', () {
      expect(checkInLabels, containsAll([needHelpLabel, pickMeUpLabel]));
      expect(checkInLabels.first, "I'm OK");
      expect(
        checkInText(pickMeUpLabel, at, latitude: 46.5, longitude: 8.25),
        '[NOTORYX Check-in] Pick me up | 2026-10-16 14:05 UTC | '
        'Radio advert 46.5000,8.2500 (may be stale)',
      );
      expect(
        checkInText(needHelpLabel, at),
        '[NOTORYX Check-in] Need help | 2026-10-16 14:05 UTC',
      );
    });

    test('the status is read back from any check-in text', () {
      expect(checkInStatusOf(checkInText(pickMeUpLabel, at)), pickMeUpLabel);
      expect(
        checkInStatusOf(checkInText(areYouOkLabel, at, battery: 40)),
        areYouOkLabel,
      );
      expect(
        checkInStatusOf('[Bastion Check-in] At Camp | 2026-01-01 10:00 UTC'),
        'At Camp',
      );
      // A status this app doesn't know still comes back as written.
      expect(
        checkInStatusOf('[NOTORYX Check-in] Running late'),
        'Running late',
      );
      expect(checkInStatusOf('Are you OK?'), isNull);
      expect(checkInStatusOf('[NOTORYX SOS] Need help | x'), isNull);
    });

    test('only the two requests ask for help', () {
      expect(checkInAsksForHelp(needHelpLabel), isTrue);
      expect(checkInAsksForHelp(pickMeUpLabel), isTrue);
      expect(checkInAsksForHelp("I'm OK"), isFalse);
      expect(checkInAsksForHelp(areYouOkLabel), isFalse);
    });

    test('a sweep survives a save', () {
      final sweep = WelfareSweep(
        startedAt: at,
        asked: const {'aa': 'North team', 'bb': 'South team'},
      ).answered('aa', WelfareAnswer(at: at, status: needHelpLabel));
      final back = WelfareSweep.fromJson(sweep.toJson())!;
      expect(back.asked, sweep.asked);
      expect(back.unansweredKeys, ['bb']);
      expect(back.answers['aa']!.needsHelp, isTrue);
      expect(back.complete, isFalse);
      expect(WelfareSweep.fromJson(const {'asked': {}}), isNull);
      expect(WelfareSweep.fromJson('nonsense'), isNull);
    });
  });

  group('FieldOpsService', () {
    late _Radio radio;
    late FieldOpsService ops;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      radio = _Radio();
      ops = FieldOpsService(radio);
      await ops.load();
      await ops.configureTrip(
        TripPlan(
          members: [radio.north.publicKeyHex, radio.south.publicKeyHex],
          sosChannel: 2,
        ),
      );
    });
    tearDown(() async {
      ops.dispose();
      await radio.stream.close();
      radio.dispose();
    });

    test('a request for help carries the position even when the trip '
        'does not share it', () {
      expect(ops.trip.shareLocation, isFalse);
      expect(ops.previewCheckIn("I'm OK"), isNot(contains('Radio advert')));
      expect(
        ops.previewCheckIn(pickMeUpLabel),
        contains('Radio advert 46.5000,8.2500'),
      );
      expect(
        ops.previewCheckIn(needHelpLabel),
        startsWith('[NOTORYX Check-in] Need help | '),
      );
    });

    test('a sweep asks every trip contact, with no trip running', () async {
      expect(ops.trip.active, isFalse);
      await ops.startSweep();
      expect(radio.sent, hasLength(2));
      expect(
        radio.sent.first,
        startsWith('North team: [NOTORYX Check-in] Are you OK? | '),
      );
      expect(radio.sent.last, startsWith('South team: '));
      expect(ops.sweep!.asked.values, ['North team', 'South team']);
      expect(ops.sweep!.unansweredKeys, hasLength(2));
      expect(ops.busy, isFalse);
    });

    test('answers are tracked per contact, and the rest can be asked '
        'again', () async {
      await ops.startSweep();
      radio.hear(radio.north, checkInText("I'm OK", DateTime.now()));
      await pumpEventQueue();
      final sweep = ops.sweep!;
      expect(sweep.answers[radio.north.publicKeyHex]!.status, "I'm OK");
      expect(sweep.unansweredKeys, [radio.south.publicKeyHex]);

      radio.sent.clear();
      await ops.askSweepAgain();
      expect(radio.sent.single, startsWith('South team: '));
      // Asking again keeps the answer already in.
      expect(ops.sweep!.answers, hasLength(1));

      radio.hear(radio.south, 'all fine here');
      await pumpEventQueue();
      expect(ops.sweep!.complete, isTrue);
      expect(ops.sweep!.answers[radio.south.publicKeyHex]!.status, isNull);
    });

    test('an answer asking for help is marked', () async {
      await ops.startSweep();
      radio.hear(radio.south, checkInText(pickMeUpLabel, DateTime.now()));
      await pumpEventQueue();
      expect(ops.sweep!.answers[radio.south.publicKeyHex]!.needsHelp, isTrue);
      expect(
        ops.entries.any((e) => e.text == 'South team answered: Pick me up'),
        isTrue,
      );
    });

    test('messages from people who were not asked do not count', () async {
      await ops.startSweep();
      radio.hear(radio.outsider, 'hello');
      await pumpEventQueue();
      expect(ops.sweep!.answers, isEmpty);
    });

    test('a sweep cannot start without a radio or contacts', () async {
      radio.connected = false;
      expect(ops.sweepUnavailable, isNotNull);
      await expectLater(ops.startSweep(), throwsStateError);
      radio.connected = true;
      await ops.configureTrip(const TripPlan());
      expect(ops.sweepUnavailable, isNotNull);
    });

    test('the sweep is kept across a restart, and can be cleared', () async {
      await ops.startSweep();
      radio.hear(radio.north, checkInText("I'm OK", DateTime.now()));
      await pumpEventQueue();
      final again = FieldOpsService(radio);
      await again.load();
      expect(again.sweep!.answers, hasLength(1));
      await again.clearSweep();
      again.dispose();
      final third = FieldOpsService(radio);
      await third.load();
      expect(third.sweep, isNull);
      third.dispose();
    });

    test('being asked offers an answer that goes to the asker only', () async {
      radio.hear(radio.outsider, checkInText(areYouOkLabel, DateTime.now()));
      await pumpEventQueue();
      expect(ops.welfareRequest!.name, 'Base camp');
      await ops.answerWelfare(needHelpLabel);
      expect(
        radio.sent.single,
        startsWith('Base camp: [NOTORYX Check-in] Need help | '),
      );
      expect(radio.sent.single, contains('Radio advert'));
      expect(ops.welfareRequest, isNull);
    });

    test('a question from a team mate is not an answer to my sweep', () async {
      await ops.startSweep();
      radio.hear(radio.north, checkInText(areYouOkLabel, DateTime.now()));
      await pumpEventQueue();
      expect(ops.sweep!.answers, isEmpty);
      expect(ops.welfareRequest!.name, 'North team');
      ops.dismissWelfare();
      expect(ops.welfareRequest, isNull);
    });

    group('silent SOS', () {
      test('sends the SOS but shows and logs nothing', () async {
        final logged = ops.entries.length;
        await ops.startSilentSos();
        expect(ops.sos.active, isTrue);
        expect(ops.sos.silent, isTrue);
        expect(ops.shownSos.active, isFalse);
        expect(radio.unrecorded, hasLength(3));
        expect(
          radio.unrecorded.first,
          startsWith('North team: [NOTORYX SOS] Need help | '),
        );
        expect(radio.unrecorded.last, startsWith('#valley-team: '));
        // No chat entries and no Field Log lines.
        expect(radio.sent, isEmpty);
        expect(radio.messages, isEmpty);
        expect(ops.entries, hasLength(logged));
        expect(ops.exportLog(), isNot(contains('SOS')));
      });

      test('reads exactly like an ordinary SOS on air', () async {
        await ops.startSilentSos();
        final hidden = radio.unrecorded.first.split(': ').last;
        expect(isSosText(hidden), isTrue);
        expect(hidden, isNot(contains(RegExp('duress|silent|hidden'))));
      });

      test('waits for the radio, then sends', () async {
        radio.connected = false;
        await ops.startSilentSos();
        expect(ops.sos.active, isTrue);
        expect(radio.unrecorded, isEmpty);
        radio.connected = true;
        await ops.sosTick();
        expect(radio.unrecorded, hasLength(3));
      });

      test('does nothing with nobody to send to', () async {
        await ops.configureTrip(const TripPlan());
        await ops.startSilentSos();
        expect(ops.sos.active, isFalse);
      });

      test('a reply stops the repeats, still without a trace', () async {
        final logged = ops.entries.length;
        await ops.startSilentSos();
        radio.hear(radio.north, 'on my way');
        await pumpEventQueue();
        expect(ops.sos.acknowledgedBy, 'North team');
        expect(ops.shownSos.active, isFalse);
        expect(ops.entries.where((e) => e.kind == 'sos'), isEmpty);
        // The reply itself is an ordinary message; only SOS lines are held.
        expect(ops.entries.length, logged);
      });

      test('stays silent across a restart', () async {
        await ops.startSilentSos();
        final again = FieldOpsService(radio);
        await again.load();
        expect(again.sos.active, isTrue);
        expect(again.sos.silent, isTrue);
        expect(again.shownSos.active, isFalse);
        expect(again.entries.where((e) => e.kind == 'sos'), isEmpty);
        again.dispose();
      });

      test('the owner can bring it into view and stop it', () async {
        await ops.startSilentSos();
        await ops.revealSos();
        expect(ops.shownSos.active, isTrue);
        expect(ops.sos.sends, 1);
        expect(ops.entries.any((e) => e.kind == 'sos'), isTrue);
        await ops.stopSos(allClear: true);
        expect(ops.sos.active, isFalse);
        expect(radio.sent.any((s) => s.contains('All clear')), isTrue);
      });

      test('holding the SOS button during one shows it instead of '
          'starting a second', () async {
        await ops.startSilentSos();
        await ops.startSos();
        expect(ops.shownSos.active, isTrue);
        expect(ops.sos.sends, 1);
        expect(radio.sent, isEmpty);
      });

      test('an ordinary SOS is never hidden by the duress PIN', () async {
        await ops.startSos();
        await ops.startSilentSos();
        expect(ops.sos.silent, isFalse);
        expect(ops.shownSos.active, isTrue);
      });

      test('"my own message" goes once, unrecorded', () async {
        final logged = ops.entries.length;
        await ops.sendSilentAlert('  Call the house now  ');
        expect(radio.unrecorded, [
          'North team: Call the house now',
          'South team: Call the house now',
          '#valley-team: Call the house now',
        ]);
        expect(ops.sos.active, isFalse);
        expect(radio.sent, isEmpty);
        expect(ops.entries, hasLength(logged));
        await ops.sendSilentAlert('   ');
        expect(radio.unrecorded, hasLength(3));
      });
    });
  });

  test('a silent SOS state survives a save and can be revealed', () {
    final s = SosState(active: true, startedAt: at, silent: true).sent(at);
    final back = SosState.fromJson(s.toJson());
    expect(back.silent, isTrue);
    expect(back.sends, 1);
    expect(back.acknowledged('x').silent, isTrue);
    expect(back.finished().silent, isTrue);
    expect(back.revealed().silent, isFalse);
    expect(back.revealed().sends, 1);
    // Saves from before this flag existed read as ordinary.
    expect(
      SosState.fromJson({
        'active': true,
        'startedAt': at.toIso8601String(),
      }).silent,
      isFalse,
    );
  });
}
