import 'dart:typed_data';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/link_watchdog.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Radio extends MeshCoreConnector {
  final sent = <Uint8List>[];
  bool connected = true;
  @override
  bool get isConnected => connected;
  @override
  Future<void> sendFrame(
    Uint8List frame, {
    String? channelSendQueueId,
    bool expectsGenericAck = false,
    bool waitForGenericAck = false,
  }) async => sent.add(frame);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('LinkWatchdog', () {
    late int probes;
    late int changes;

    LinkWatchdog watchdog(FakeAsync async, {bool failingProbe = false}) {
      probes = 0;
      changes = 0;
      final start = DateTime(2026, 3, 1, 9);
      return LinkWatchdog(
        probe: () async {
          probes++;
          if (failingProbe) throw StateError('write failed');
        },
        onChanged: () => changes++,
        clock: () => start.add(async.elapsed),
      )..start();
    }

    test('a link that keeps sending is never asked or flagged', () {
      fakeAsync((async) {
        final w = watchdog(async);
        for (var i = 0; i < 30; i++) {
          async.elapse(const Duration(seconds: 60));
          w.heard();
        }
        expect(probes, 0);
        expect(w.health, LinkHealth.ok);
        w.stop();
      });
    });

    test('a quiet link is asked, and an answer keeps it healthy', () {
      fakeAsync((async) {
        final w = watchdog(async);
        async.elapse(const Duration(minutes: 2, seconds: 5));
        expect(probes, 1);
        expect(w.health, LinkHealth.probing);
        w.heard();
        expect(w.health, LinkHealth.ok);
        expect(w.silentSince, isNull);
        // The next question waits a full quiet period again.
        async.elapse(const Duration(minutes: 1));
        expect(probes, 1);
        w.stop();
      });
    });

    test('two unanswered questions make the link silent', () {
      fakeAsync((async) {
        final w = watchdog(async);
        async.elapse(const Duration(minutes: 2, seconds: 5));
        expect(probes, 1);
        async.elapse(const Duration(seconds: 10));
        expect(probes, 2);
        expect(w.health, LinkHealth.probing);
        async.elapse(const Duration(seconds: 10));
        expect(w.health, LinkHealth.silent);
        expect(w.silentSince, isNotNull);
        // It stops asking once silent.
        async.elapse(const Duration(minutes: 10));
        expect(probes, 2);
        w.stop();
      });
    });

    test('any frame clears a silent link', () {
      fakeAsync((async) {
        final w = watchdog(async);
        async.elapse(const Duration(minutes: 3));
        expect(w.health, LinkHealth.silent);
        w.heard();
        expect(w.health, LinkHealth.ok);
        expect(w.silentSince, isNull);
        w.stop();
      });
    });

    test('a question that cannot be sent still ends in silent', () {
      fakeAsync((async) {
        final w = watchdog(async, failingProbe: true);
        async.elapse(const Duration(minutes: 3));
        expect(w.health, LinkHealth.silent);
        w.stop();
      });
    });

    test('off (zero minutes) never asks', () {
      fakeAsync((async) {
        final w = watchdog(async)..quietAfter = Duration.zero;
        async.elapse(const Duration(hours: 2));
        expect(probes, 0);
        expect(w.health, LinkHealth.ok);
        w.stop();
      });
    });

    test('stopping clears the state and ignores later frames', () {
      fakeAsync((async) {
        final w = watchdog(async);
        async.elapse(const Duration(minutes: 3));
        w.stop();
        expect(w.health, LinkHealth.ok);
        expect(w.lastHeardAt, isNull);
        w.heard();
        expect(w.lastHeardAt, isNull);
        async.elapse(const Duration(minutes: 10));
        expect(probes, 2);
      });
    });
  });

  group('connector', () {
    late _Radio radio;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      PrefsManager.reset();
      await PrefsManager.initialize();
      radio = _Radio();
    });
    tearDown(() => radio.dispose());

    int asked() => radio.sent.where((f) => f[0] == cmdGetBattAndStorage).length;

    test('a silent link is reported, and differs from disconnected', () {
      fakeAsync((async) {
        var notified = 0;
        radio.addListener(() => notified++);
        radio.debugLinkWatchdog.start();
        expect(radio.isLinkSilent, isFalse);

        async.elapse(const Duration(minutes: 3));
        expect(asked(), 2);
        expect(radio.isLinkSilent, isTrue);
        expect(radio.linkSilentSince, isNotNull);
        expect(notified, greaterThan(0));

        // Once the phone knows the link is down it is disconnected, not
        // silent.
        radio.connected = false;
        expect(radio.isLinkSilent, isFalse);
        expect(radio.linkSilentSince, isNull);
      });
    });

    test('a frame from the radio clears the warning', () {
      fakeAsync((async) {
        radio.debugLinkWatchdog.start();
        async.elapse(const Duration(minutes: 3));
        expect(radio.isLinkSilent, isTrue);
        radio.handleFrameForTest([respCodeOk]);
        expect(radio.isLinkSilent, isFalse);
        expect(radio.lastInboundAt, isNotNull);
      });
    });

    test('each radio is watched on its own', () {
      fakeAsync((async) {
        final second = _Radio();
        radio.debugLinkWatchdog.start();
        second.debugLinkWatchdog.start();
        async.elapse(const Duration(minutes: 2, seconds: 5));
        second.handleFrameForTest([respCodeOk]);
        async.elapse(const Duration(seconds: 30));
        expect(radio.isLinkSilent, isTrue);
        expect(second.isLinkSilent, isFalse);
        second.dispose();
      });
    });

    for (final target in const <LinkTarget>[
      TcpLinkTarget('192.168.1.40', 5000),
      UsbLinkTarget('/dev/cu.usbmodem101', 115200),
    ]) {
      test('reconnect drops a silent ${target.transport.name} link and '
          'retries it', () {
        fakeAsync((async) {
          final plain = MeshCoreConnector();
          final attempts = <LinkTarget>[];
          plain
            ..debugLinkReconnectOverride = (t) async {
              attempts.add(t);
            }
            ..debugRememberLink(target)
            ..debugMarkConnected();
          plain.reconnectSilentLink();
          async.flushMicrotasks();
          expect(plain.isConnected, isFalse);
          expect(plain.isAutoReconnectScheduled, isTrue);
          async.elapse(const Duration(seconds: 1));
          expect(attempts, [target]);
          plain.dispose();
        });
      });
    }
  });
}
