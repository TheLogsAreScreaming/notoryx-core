import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/connector/radio_manager.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/field_ops.dart';
import 'package:meshcore_open/models/message.dart';
import 'package:meshcore_open/services/app_lock_service.dart';
import 'package:meshcore_open/services/field_ops_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/widgets/app_lock_gate.dart';
import 'package:meshcore_open/widgets/link_silent_banner.dart';
import 'package:meshcore_open/widgets/radio_list.dart';
import 'package:meshcore_open/widgets/sos_panel.dart';
import 'package:meshcore_open/widgets/welfare_request_card.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Radio extends MeshCoreConnector {
  _Radio({super.slot});

  var reconnects = 0;
  final stream = StreamController<Message>.broadcast();
  final unrecorded = <String>[];
  final sent = <String>[];
  final person = Contact(
    publicKey: Uint8List.fromList(List.filled(32, 7)),
    name: 'Trail partner',
    type: advTypeChat,
    pathLength: -1,
    path: Uint8List(0),
    lastSeen: DateTime.now(),
  );

  @override
  bool get isConnected => true;
  @override
  bool get isLoadingContacts => false;
  @override
  String get deviceDisplayName => slot.isEmpty ? 'Ridge radio' : 'Valley radio';
  @override
  List<Contact> get contacts => [person];
  @override
  Stream<Message> get receivedDirectMessages => stream.stream;
  @override
  List<Message> getMessages(Contact c) => const [];
  @override
  Future<void> sendFrame(
    Uint8List frame, {
    String? channelSendQueueId,
    bool expectsGenericAck = false,
    bool waitForGenericAck = false,
  }) async {}
  @override
  Future<void> sendMessage(
    Contact contact,
    String text, {
    String? originalText,
    String? translatedLanguageCode,
    String? translationModelId,
  }) async => sent.add(text);
  @override
  Future<void> sendUnrecordedMessage(Contact contact, String text) async =>
      unrecorded.add(text);
  @override
  Future<void> reconnectSilentLink() async => reconnects++;

  /// Runs the watchdog until it gives up on this link.
  void goSilent() {
    debugLinkWatchdog.start();
    for (var i = 0; i < 40; i++) {
      debugLinkWatchdog.check();
    }
  }
}

class _Auth implements DeviceAuthenticator {
  @override
  Future<bool> isAvailable() async => true;
  @override
  Future<bool> authenticate(String reason) async => true;
}

Widget _app(Widget home) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: home,
);

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });
  tearDown(PrefsManager.reset);

  testWidgets('a silent radio is shown as connected but silent, per radio, '
      'with a reconnect', (tester) async {
    final first = _Radio();
    final radios = RadioManager(first, create: (slot) => _Radio(slot: slot));
    final second = radios.add() as _Radio;
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<RadioManager>.value(value: radios),
          ChangeNotifierProvider<MeshCoreConnector>.value(value: first),
        ],
        child: _app(
          const Scaffold(
            body: SingleChildScrollView(
              child: Column(children: [LinkSilentBanner(), RadioListSection()]),
            ),
          ),
        ),
      ),
    );
    expect(find.text('Connected but silent'), findsNothing);

    second.goSilent();
    // The connector batches its change notices for a moment.
    await tester.pump(const Duration(milliseconds: 500));
    expect(second.isLinkSilent, isTrue);
    expect(first.isLinkSilent, isFalse);
    expect(find.byKey(const ValueKey('link-silent-r2')), findsOneWidget);
    expect(find.byKey(const ValueKey('link-silent-')), findsNothing);
    expect(find.textContaining('Valley radio is still connected'), findsOne);
    // The banner's heading, and the radio's status in the list.
    expect(find.textContaining('Connected but silent'), findsNWidgets(2));

    await tester.tap(find.text('Reconnect'));
    expect(second.reconnects, 1);
    expect(first.reconnects, 0);

    // A frame from the radio clears it.
    second.handleFrameForTest([respCodeOk]);
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.textContaining('Connected but silent'), findsNothing);

    first.debugLinkWatchdog.stop();
    second.debugLinkWatchdog.stop();
    await tester.pumpWidget(const SizedBox());
    radios.dispose();
    first.dispose();
    second.dispose();
  });

  group('lock screen PIN', () {
    late _Radio radio;
    late FieldOpsService ops;
    late AppLockService lock;

    Future<void> start(WidgetTester tester) async {
      radio = _Radio();
      await tester.runAsync(() async {
        final prefs = await SharedPreferences.getInstance();
        final setup = AppLockService(prefs, authenticator: _Auth());
        await setup.setEnabled(true, 'r');
        await setup.setPin('2468');
        await setup.setDuressPin('1357');
        lock = AppLockService(prefs, authenticator: _Auth());
        ops = FieldOpsService(radio);
        await ops.load();
        await ops.configureTrip(TripPlan(members: [radio.person.publicKeyHex]));
      });
      lock
        ..onDuress = ((_, _) => unawaited(ops.startSilentSos()))
        ..onOwnerPin = () => unawaited(ops.revealSos());
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider<AppLockService>.value(value: lock),
            ChangeNotifierProvider<FieldOpsService>.value(value: ops),
            ChangeNotifierProvider<MeshCoreConnector>.value(value: radio),
          ],
          child: _app(
            const AppLockGate(
              child: Scaffold(
                body: Column(children: [Text('Inside the app'), SosPanel()]),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
    }

    Future<void> type(WidgetTester tester, String pin) async {
      await tester.enterText(find.byKey(const ValueKey('lock-pin')), pin);
      await tester.tap(find.byKey(const ValueKey('lock-pin-submit')));
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pump();
      await tester.pump();
    }

    Future<void> finish(WidgetTester tester) async {
      await tester.pumpWidget(const SizedBox());
      ops.dispose();
      await radio.stream.close();
      radio.dispose();
    }

    testWidgets('the duress PIN opens the app, sends the SOS and shows '
        'nothing', (tester) async {
      await start(tester);
      expect(find.byKey(const ValueKey('lock-pin')), findsOneWidget);
      await type(tester, '1357');

      expect(lock.locked, isFalse);
      expect(find.byKey(const ValueKey('lock-pin')), findsNothing);
      expect(radio.unrecorded.single, startsWith('[NOTORYX SOS] Need help'));
      expect(ops.sos.active, isTrue);
      // The screen looks as it does with no SOS: the idle hold button, no
      // banner, no message.
      expect(find.byKey(const ValueKey('sos-active')), findsNothing);
      expect(find.byKey(const ValueKey('sos-hold')), findsOneWidget);
      expect(find.byType(SnackBar), findsNothing);
      expect(find.textContaining('SOS ACTIVE'), findsNothing);
      await finish(tester);
    });

    testWidgets('a wrong PIN says so and stays locked', (tester) async {
      await start(tester);
      await type(tester, '0000');
      expect(lock.locked, isTrue);
      expect(find.text('Wrong PIN.'), findsOneWidget);
      expect(radio.unrecorded, isEmpty);
      await finish(tester);
    });

    testWidgets('the owner PIN afterwards brings the hidden SOS into '
        'view', (tester) async {
      await start(tester);
      await type(tester, '1357');
      expect(ops.sos.silent, isTrue);
      // The app locks again later; this time the owner's own PIN opens it.
      final prefs = await tester.runAsync(SharedPreferences.getInstance);
      final relocked = AppLockService(prefs!, authenticator: _Auth())
        ..onOwnerPin = () => unawaited(ops.revealSos());
      expect(relocked.locked, isTrue);
      await tester.runAsync(() => relocked.submitPin('2468'));
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pump();
      expect(ops.sos.silent, isFalse);
      expect(find.byKey(const ValueKey('sos-active')), findsOneWidget);
      await finish(tester);
    });
  });

  testWidgets('being asked "Are you OK?" offers one tap answers', (
    tester,
  ) async {
    final radio = _Radio();
    late FieldOpsService ops;
    await tester.runAsync(() async {
      ops = FieldOpsService(radio);
      await ops.load();
    });
    await tester.pumpWidget(
      ChangeNotifierProvider<FieldOpsService>.value(
        value: ops,
        child: _app(const Scaffold(body: WelfareRequestCard())),
      ),
    );
    expect(find.byKey(const ValueKey('welfare-request')), findsNothing);

    await tester.runAsync(() async {
      radio.stream.add(
        Message(
          senderKey: radio.person.publicKey,
          text: checkInText(areYouOkLabel, DateTime.now()),
          timestamp: DateTime.now(),
          isOutgoing: false,
        ),
      );
      await Future<void>.delayed(Duration.zero);
    });
    await tester.pump();
    expect(find.text('Trail partner asks: are you OK?'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('welfare-ok')));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump();
    expect(radio.sent.single, startsWith("[NOTORYX Check-in] I'm OK | "));
    expect(find.byKey(const ValueKey('welfare-request')), findsNothing);

    await tester.pumpWidget(const SizedBox());
    ops.dispose();
    await radio.stream.close();
    radio.dispose();
  });
}
