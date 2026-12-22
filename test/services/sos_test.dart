import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/field_ops.dart';
import 'package:meshcore_open/models/message.dart';
import 'package:meshcore_open/services/field_ops_service.dart';
import 'package:meshcore_open/widgets/sos_panel.dart';

class _Radio extends MeshCoreConnector {
  bool connected = true;
  final stream = StreamController<Message>.broadcast();
  final sent = <Message>[];
  final channelSends = <String>[];
  var signedSends = 0;
  final person = Contact(
    publicKey: Uint8List.fromList(List.filled(32, 7)),
    name: 'Trail partner',
    type: advTypeChat,
    pathLength: -1,
    path: Uint8List(0),
    lastSeen: DateTime.now(),
  );
  final team = Channel(
    index: 2,
    name: '#search-team',
    psk: Uint8List.fromList(List.filled(16, 9)),
  );
  @override
  bool get isConnected => connected;
  @override
  bool get isLoadingContacts => false;
  @override
  List<Contact> get contacts => [person];
  @override
  List<Channel> get channels => [team];
  @override
  Stream<Message> get receivedDirectMessages => stream.stream;
  @override
  List<Message> getMessages(Contact c) => sent;
  @override
  Future<void> sendMessage(
    Contact contact,
    String text, {
    String? originalText,
    String? translatedLanguageCode,
    String? translationModelId,
  }) async {
    sent.add(
      Message(
        senderKey: contact.publicKey,
        text: text,
        timestamp: DateTime.now(),
        isOutgoing: true,
        status: MessageStatus.pending,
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
  }) async {
    channelSends.add('${channel.name}: $text');
    if (sign) signedSends++;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('SOS text and state', () {
    final at = DateTime.utc(2026, 10, 16, 14, 5);
    test('carries position and battery when known', () {
      expect(
        sosText(at, latitude: 35.12346, longitude: -80.5, battery: 64),
        '[NOTORYX SOS] Need help | 2026-10-16 14:05 UTC | Radio advert 35.1235,-80.5000 (may be stale) | Battery 64%',
      );
      expect(sosText(at), contains('No position'));
      expect(
        sosAllClearText(at),
        '[NOTORYX SOS] All clear | 2026-10-16 14:05 UTC',
      );
    });
    test('repeats every five minutes at first, with no limit', () {
      var s = const SosState(active: true);
      expect(s.dueAt(at), true);
      s = s.sent(at);
      expect(s.dueAt(at.add(const Duration(minutes: 4))), false);
      expect(s.nextSendAt, at.add(sosRepeatInterval));
      expect(s.dueAt(at.add(sosRepeatInterval)), true);
      for (var i = 1; i < 200; i++) {
        s = s.sent(at);
      }
      expect(s.sends, 200);
      expect(s.nextSendAt, at.add(const Duration(minutes: 30)));
      expect(s.dueAt(at.add(const Duration(minutes: 29))), false);
      expect(s.dueAt(at.add(const Duration(minutes: 30))), true);
    });
    test('the gap grows: 5, 10, 20, then 30 minutes', () {
      Duration after(int sends) => sosRepeatIntervalAfter(sends);
      for (var sends = 0; sends < 6; sends++) {
        expect(after(sends), const Duration(minutes: 5), reason: '$sends');
      }
      for (var sends = 6; sends < 12; sends++) {
        expect(after(sends), const Duration(minutes: 10), reason: '$sends');
      }
      for (var sends = 12; sends < 18; sends++) {
        expect(after(sends), const Duration(minutes: 20), reason: '$sends');
      }
      expect(after(18), const Duration(minutes: 30));
      expect(after(500), const Duration(minutes: 30));
    });
    test('ended repeats send nothing more and survive a save', () {
      final s = SosState(active: true, startedAt: at).sent(at).finished();
      expect(s.sends, 1);
      expect(s.dueAt(at.add(const Duration(days: 1))), false);
      expect(s.nextSendAt, isNull);
      final back = SosState.fromJson(s.toJson());
      expect(back.ended, true);
      expect(back.nextSendAt, isNull);
      expect(back.sent(at).ended, true);
      expect(back.acknowledged('Sam').ended, true);
    });
    test('acknowledgement stops repeats', () {
      final s = const SosState(active: true).sent(at).acknowledged('Sam');
      expect(s.dueAt(at.add(const Duration(hours: 1))), false);
      expect(s.nextSendAt, isNull);
      expect(SosState.idle.dueAt(at), false);
    });
    test('needs a radio and somewhere to send', () {
      String? reason({
        bool connected = true,
        int contacts = 1,
        bool channel = false,
      }) => sosUnavailableReason(
        ready: true,
        storageError: false,
        connected: connected,
        selectedContacts: contacts,
        availableContacts: contacts,
        hasChannel: channel,
      );
      expect(reason(), isNull);
      expect(reason(connected: false), contains('Connect'));
      expect(reason(contacts: 0), contains('SOS channel'));
      expect(reason(contacts: 0, channel: true), isNull);
    });
    test('SOS channel survives a save', () {
      final plan = TripPlan.fromJson(const TripPlan(sosChannel: 2).toJson());
      expect(plan.sosChannel, 2);
      expect(TripPlan.fromJson(const {}).sosChannel, -1);
    });
  });

  group('FieldOpsService SOS', () {
    late _Radio radio;
    late FieldOpsService ops;
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      radio = _Radio();
      ops = FieldOpsService(radio);
      await ops.load();
      await ops.configureTrip(
        TripPlan(members: [radio.person.publicKeyHex], sosChannel: 2),
      );
    });
    tearDown(() async {
      ops.dispose();
      await radio.stream.close();
      radio.dispose();
    });

    test('sends to contacts and channel without an active trip', () async {
      expect(ops.trip.active, false);
      await ops.startSos();
      expect(ops.sos.active, true);
      expect(ops.sos.sends, 1);
      expect(radio.sent.single.text, startsWith('[NOTORYX SOS] Need help'));
      expect(
        radio.channelSends.single,
        startsWith('#search-team: [NOTORYX SOS]'),
      );
      expect(ops.entries.where((e) => e.kind == 'sos'), hasLength(3));
      // The channel SOS asks to be signed; the tag text stays as it was.
      expect(radio.signedSends, 1);
      // Not due again until the repeat interval passes.
      await ops.sosTick();
      expect(radio.sent, hasLength(1));
    });

    test('a reply from a trip contact acknowledges it', () async {
      await ops.startSos();
      radio.stream.add(
        Message(
          senderKey: radio.person.publicKey,
          text: 'On our way',
          timestamp: DateTime.now(),
          isOutgoing: false,
        ),
      );
      await pumpEventQueue();
      expect(ops.sos.acknowledgedBy, 'Trail partner');
      expect(ops.sos.nextSendAt, isNull);
      expect(
        ops.entries.any(
          (e) => e.text.contains('acknowledged by Trail partner'),
        ),
        true,
      );
    });

    test('stop with all clear tells everyone once', () async {
      await ops.startSos();
      await ops.stopSos(allClear: true);
      expect(ops.sos.active, false);
      expect(radio.sent.last.text, startsWith('[NOTORYX SOS] All clear'));
      expect(radio.channelSends.last, contains('All clear'));
      expect(radio.sent, hasLength(2));
    });

    test('refuses while disconnected', () async {
      radio.connected = false;
      await expectLater(ops.startSos(), throwsStateError);
      expect(radio.sent, isEmpty);
    });
  });

  group('SOS panel', () {
    late _Radio radio;
    late FieldOpsService ops;
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      radio = _Radio();
      ops = FieldOpsService(radio);
      await ops.load();
      await ops.configureTrip(TripPlan(members: [radio.person.publicKeyHex]));
    });
    tearDown(() async {
      ops.dispose();
      await radio.stream.close();
      radio.dispose();
    });

    // Storage writes were chained outside the test's fake clock in setUp, so
    // let real time pass for them.
    Future<void> settle(WidgetTester tester) async {
      for (var i = 0; i < 3; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pump();
      }
    }

    Widget app() => MultiProvider(
      providers: [
        ChangeNotifierProvider<MeshCoreConnector>.value(value: radio),
        ChangeNotifierProvider<FieldOpsService>.value(value: ops),
      ],
      child: const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: SosPanel()),
      ),
    );

    testWidgets('the lock screen sends without opening a navigator', (
      tester,
    ) async {
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider<MeshCoreConnector>.value(value: radio),
            ChangeNotifierProvider<FieldOpsService>.value(value: ops),
          ],
          child: Localizations(
            locale: const Locale('en'),
            delegates: AppLocalizations.localizationsDelegates,
            child: const Directionality(
              textDirection: TextDirection.ltr,
              child: Material(child: LockScreenSos()),
            ),
          ),
        ),
      );
      await tester.pump();
      final gesture = await tester.startGesture(
        tester.getCenter(find.byKey(const ValueKey('sos-hold'))),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 2100));
      await gesture.up();
      await settle(tester);
      expect(radio.sent, hasLength(1));
      await ops.stopSos(allClear: true);
      await settle(tester);
      ops.dispose();
      ops = FieldOpsService(radio);
      radio.sent.clear();
    });

    testWidgets('a tap does not send; a 2 second hold does', (tester) async {
      await tester.pumpWidget(app());
      await tester.tap(find.byKey(const ValueKey('sos-hold')));
      await tester.pump(const Duration(seconds: 3));
      expect(radio.sent, isEmpty);

      final gesture = await tester.startGesture(
        tester.getCenter(find.byKey(const ValueKey('sos-hold'))),
      );
      await tester.pump(); // The hold animation starts on this frame.
      await tester.pump(const Duration(milliseconds: 1000));
      expect(find.text('KEEP HOLDING…'), findsOneWidget);
      expect(radio.sent, isEmpty);
      await tester.pump(const Duration(milliseconds: 1100));
      await gesture.up();
      await settle(tester);

      expect(radio.sent, hasLength(1));
      expect(find.text('SOS ACTIVE'), findsOneWidget);

      await tester.tap(find.text("I'M SAFE"));
      await settle(tester);
      expect(find.text('HOLD FOR SOS'), findsOneWidget);
      ops.dispose();
      ops = FieldOpsService(radio);
    });

    // A screen reader's double-tap (or its long press) on the SOS button.
    void readerAction(WidgetTester tester, SemanticsAction action) {
      final node = tester.getSemantics(find.byKey(const ValueKey('sos-hold')));
      node.owner!.performAction(node.id, action);
    }

    void screenReaderOn(WidgetTester tester) {
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(accessibleNavigation: true);
      addTearDown(
        tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
      );
    }

    testWidgets('with a screen reader, SOS asks before sending and Cancel '
        'sends nothing', (tester) async {
      screenReaderOn(tester);
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(app());
      expect(
        find.bySemanticsLabel('SOS. Double-tap, then confirm to send.'),
        findsOneWidget,
      );

      for (final action in [SemanticsAction.tap, SemanticsAction.longPress]) {
        readerAction(tester, action);
        await tester.pump();
        expect(find.text('Send SOS now?'), findsOneWidget);
        expect(radio.sent, isEmpty);
        await tester.tap(find.byKey(const ValueKey('sos-confirm-cancel')));
        await settle(tester);
        expect(radio.sent, isEmpty);
        expect(find.byKey(const ValueKey('sos-hold')), findsOneWidget);
      }
      handle.dispose();
    });

    testWidgets('with a screen reader, confirming sends the SOS once', (
      tester,
    ) async {
      screenReaderOn(tester);
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(app());
      readerAction(tester, SemanticsAction.tap);
      await tester.pump();
      // The question is announced as it appears, and both answers are
      // full-width buttons a screen reader can reach.
      final prompt = tester.getSemantics(find.text('Send SOS now?'));
      expect(prompt.hasFlag(SemanticsFlag.isLiveRegion), isTrue);
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));

      await tester.tap(find.byKey(const ValueKey('sos-confirm-send')));
      await settle(tester);
      expect(radio.sent, hasLength(1));
      expect(find.text('SOS ACTIVE'), findsOneWidget);
      handle.dispose();
      await tester.tap(find.text("I'M SAFE"));
      await settle(tester);
      ops.dispose();
      ops = FieldOpsService(radio);
    });

    testWidgets('without a screen reader nothing asks: the semantics long '
        'press still sends as before', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(app());
      expect(find.bySemanticsLabel('SOS. Hold to send.'), findsOneWidget);
      readerAction(tester, SemanticsAction.longPress);
      await settle(tester);
      expect(find.text('Send SOS now?'), findsNothing);
      expect(radio.sent, hasLength(1));
      handle.dispose();
      await tester.tap(find.text("I'M SAFE"));
      await settle(tester);
      ops.dispose();
      ops = FieldOpsService(radio);
    });

    testWidgets('a keyboard reaches SOS, Enter asks first, and the focus '
        'ring shows', (tester) async {
      await tester.pumpWidget(app());
      final hold = find.byKey(const ValueKey('sos-hold'));
      bool onHold() {
        final focused = FocusManager.instance.primaryFocus?.context;
        if (focused == null) return false;
        var inside = false;
        focused.visitAncestorElements((e) {
          inside = e.widget.key == const ValueKey('sos-hold');
          return !inside;
        });
        return inside;
      }

      Future<void> tabToHold() async {
        for (var i = 0; i < 20 && !onHold(); i++) {
          await tester.sendKeyEvent(LogicalKeyboardKey.tab);
          await tester.pump();
        }
        expect(onHold(), isTrue, reason: 'Tab never reached the SOS button');
      }

      double ring() =>
          ((tester
                              .widget<Container>(
                                find
                                    .descendant(
                                      of: hold,
                                      matching: find.byType(Container),
                                    )
                                    .first,
                              )
                              .decoration!
                          as BoxDecoration)
                      .border!
                  as Border)
              .top
              .width;

      final idle = ring();
      await tabToHold();
      expect(ring(), greaterThan(idle));

      // Enter asks; focus waits on Cancel, so a second Enter cancels.
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(find.text('Send SOS now?'), findsOneWidget);
      expect(radio.sent, isEmpty);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await settle(tester);
      expect(radio.sent, isEmpty);
      expect(hold, findsOneWidget);

      // Space asks too; Shift+Tab back to SEND SOS and Enter sends once.
      await tabToHold();
      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pump();
      expect(find.text('Send SOS now?'), findsOneWidget);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shift);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shift);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await settle(tester);
      expect(radio.sent, hasLength(1));
      await tester.tap(find.text("I'M SAFE"));
      await settle(tester);
      ops.dispose();
      ops = FieldOpsService(radio);
    });

    testWidgets('the lock screen asks in place, without a navigator', (
      tester,
    ) async {
      screenReaderOn(tester);
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider<MeshCoreConnector>.value(value: radio),
            ChangeNotifierProvider<FieldOpsService>.value(value: ops),
          ],
          child: Localizations(
            locale: const Locale('en'),
            delegates: AppLocalizations.localizationsDelegates,
            child: MediaQuery(
              data: const MediaQueryData(accessibleNavigation: true),
              child: const Directionality(
                textDirection: TextDirection.ltr,
                child: Material(child: LockScreenSos()),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      readerAction(tester, SemanticsAction.tap);
      await tester.pump();
      expect(find.text('Send SOS now?'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('sos-confirm-send')));
      await settle(tester);
      expect(radio.sent, hasLength(1));
      handle.dispose();
      await ops.stopSos(allClear: true);
      await settle(tester);
      ops.dispose();
      ops = FieldOpsService(radio);
    });
  });
}
