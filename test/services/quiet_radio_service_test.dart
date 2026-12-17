import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/models/radio_rx_packet.dart';
import 'package:meshcore_open/services/quiet_radio_service.dart';

class _Radio extends MeshCoreConnector {
  bool connected = false;
  bool demo = false;
  final _listeners = <VoidCallback>{};

  // The real connector batches its notifications; these arrive at once.
  @override
  void addListener(VoidCallback listener) => _listeners.add(listener);
  @override
  void removeListener(VoidCallback listener) => _listeners.remove(listener);
  @override
  bool get isConnected => connected;
  @override
  bool get isDemoRadio => demo;
  void set(bool value) {
    connected = value;
    for (final listener in _listeners.toList()) {
      listener();
    }
  }
}

void main() {
  late _Radio radio;
  late ValueNotifier<int> minutes;
  late StreamController<RadioRxPacket> packets;

  /// When the OS would show the alert, or null.
  DateTime? alertAt;
  late int scheduled;

  final start = DateTime.utc(2026, 12, 16, 12);
  final packet = RadioRxPacket(
    raw: Uint8List(4),
    snr: 5,
    rssi: -90,
    receivedAt: start,
  );

  void run(void Function(FakeAsync async, QuietRadioService service) body) {
    fakeAsync((async) {
      final service = QuietRadioService(
        radio,
        settings: minutes,
        quietMinutes: () => minutes.value,
        schedule: (at, _) async {
          scheduled++;
          alertAt = at;
        },
        cancel: () async => alertAt = null,
        packets: packets.stream,
        clock: () => start.add(async.elapsed),
      );
      body(async, service);
      service.dispose();
      async.flushMicrotasks();
      expect(alertAt, isNull, reason: 'dispose leaves no alert behind');
    });
  }

  setUp(() {
    radio = _Radio();
    minutes = ValueNotifier(45);
    packets = StreamController.broadcast(sync: true);
    alertAt = null;
    scheduled = 0;
  });

  test('connecting sets the alert and each packet pushes it back', () {
    run((async, _) {
      async.flushMicrotasks();
      expect(alertAt, isNull);

      radio.set(true);
      async.flushMicrotasks();
      expect(alertAt, start.add(const Duration(minutes: 45)));

      async.elapse(const Duration(minutes: 30));
      packets.add(packet);
      async.flushMicrotasks();
      expect(alertAt, start.add(const Duration(minutes: 75)));
    });
  });

  test('a burst of packets moves the alert once', () {
    run((async, _) {
      radio.set(true);
      async.elapse(const Duration(minutes: 5));
      for (var i = 0; i < 20; i++) {
        packets.add(packet);
        async.elapse(const Duration(seconds: 1));
      }
      expect(scheduled, 2);
    });
  });

  test('once it has fired it stays quiet until something is heard', () {
    run((async, _) {
      radio.set(true);
      async.elapse(const Duration(hours: 5));
      radio.set(true);
      async.flushMicrotasks();
      expect(scheduled, 1);
      packets.add(packet);
      async.flushMicrotasks();
      expect(scheduled, 2);
    });
  });

  test('disconnecting or turning it off cancels the alert', () {
    run((async, _) {
      radio.set(true);
      radio.set(false);
      async.flushMicrotasks();
      expect(alertAt, isNull);
      packets.add(packet);
      async.flushMicrotasks();
      expect(alertAt, isNull);

      radio.set(true);
      minutes.value = 0;
      async.flushMicrotasks();
      expect(alertAt, isNull);

      minutes.value = 120;
      async.flushMicrotasks();
      expect(alertAt, start.add(const Duration(minutes: 120)));
    });
  });

  test('the demo radio never alerts', () {
    radio.demo = true;
    run((async, _) {
      radio.set(true);
      async.flushMicrotasks();
      expect(scheduled, 0);
    });
  });
}
