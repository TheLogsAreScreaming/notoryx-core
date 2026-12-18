import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/services/tak_cot.dart';
import 'package:meshcore_open/services/tak_feed_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _start = DateTime.utc(2026, 11, 27, 12);

List<int> _event({
  String uid = 'ANDROID-0a1b2c3d',
  String type = 'a-f-G-U-C',
  String callsign = 'Ranger One',
  double lat = 44.4321,
  double lon = -72.1234,
  DateTime? time,
  Duration staleAfter = const Duration(minutes: 5),
  String remarks = 'At the north gate',
}) {
  final at = time ?? _start;
  String t(DateTime d) => d.toUtc().toIso8601String();
  return utf8.encode(
    '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
    '<event version="2.0" uid="$uid" type="$type" how="h-e" '
    'time="${t(at)}" start="${t(at)}" stale="${t(at.add(staleAfter))}">'
    '<point lat="$lat" lon="$lon" hae="120.0" ce="9.0" le="9.0"/>'
    '<detail><contact callsign="$callsign"/>'
    '<remarks>$remarks</remarks></detail></event>',
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('parseCotEvent', () {
    test('reads a contact', () {
      final c = parseCotEvent(_event())!;
      expect(c.uid, 'ANDROID-0a1b2c3d');
      expect(c.callsign, 'Ranger One');
      expect(c.type, 'a-f-G-U-C');
      expect(c.lat, 44.4321);
      expect(c.lon, -72.1234);
      expect(c.remarks, 'At the north gate');
      expect(c.time, _start);
      expect(c.stale, _start.add(const Duration(minutes: 5)));
      expect(c.isMarker, isFalse);
      expect(c.isHostile, isFalse);
    });

    test('reads a marker, and tells hostile from friendly', () {
      final marker = parseCotEvent(
        _event(uid: 'marker-1', type: 'b-m-p-s-m', callsign: 'Water'),
      )!;
      expect(marker.isMarker, isTrue);
      expect(parseCotEvent(_event(type: 'a-h-G'))!.isHostile, isTrue);
    });

    test('unescapes XML and falls back to the uid for a name', () {
      final c = parseCotEvent(
        _event(callsign: '', remarks: 'Tom &amp; Ana &lt;ok&gt;'),
      )!;
      expect(c.callsign, 'ANDROID-0a1b2c3d');
      expect(c.remarks, 'Tom & Ana <ok>');
    });

    test('ignores this app\'s own events coming back', () {
      expect(parseCotEvent(_event(uid: 'MESHCORE-00112233AABBCCDD')), isNull);
    });

    test('ignores what is not a usable position', () {
      expect(parseCotEvent(utf8.encode('hello')), isNull);
      expect(parseCotEvent(utf8.encode('<event uid="x"')), isNull);
      expect(parseCotEvent(const []), isNull);
      expect(parseCotEvent(_event(type: 'b-t-f')), isNull); // chat
      expect(parseCotEvent(_event(type: 't-x-d-d')), isNull); // delete
      expect(parseCotEvent(_event(lat: 0, lon: 0)), isNull);
      expect(parseCotEvent(_event(lat: 91)), isNull);
      expect(parseCotEvent(_event(lon: -181)), isNull);
      expect(parseCotEvent(_event(uid: '')), isNull);
      expect(
        parseCotEvent(_event(remarks: 'x' * (takMaxEventBytes + 1))),
        isNull,
      );
    });

    test('strips control characters and caps long text', () {
      final c = parseCotEvent(_event(callsign: 'A&#10;B', remarks: 'r' * 500))!;
      expect(c.callsign, 'A B');
      expect(c.remarks.length, 200);
    });
  });

  group('TakFeedService receiving', () {
    late DateTime now;
    late TakFeedService feed;
    late List<int> listeningOn;
    late int stops;
    late bool failListen;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      PrefsManager.reset();
      await PrefsManager.initialize();
      now = _start;
      listeningOn = [];
      stops = 0;
      failListen = false;
      feed = TakFeedService(
        connector: MeshCoreConnector.new,
        send: (_, _, _) async {},
        listen: (port, onDatagram) async {
          if (failListen) throw StateError('Address already in use');
          listeningOn.add(port);
          return () async => stops++;
        },
        clock: () => now,
      )..load();
    });
    tearDown(() => feed.dispose());

    test('off until turned on, and hears nothing while off', () async {
      expect(feed.receiveEnabled, isFalse);
      expect(listeningOn, isEmpty);
      feed.handleDatagram(_event());
      expect(feed.receivedContacts, isEmpty);
    });

    test('turning it on listens on the chosen port', () async {
      expect(await feed.setReceivePort(80), isFalse);
      expect(await feed.setReceivePort(8087), isTrue);
      await feed.setReceiveEnabled(true);
      expect(listeningOn, [8087]);
      expect(feed.receiveError, isNull);
      // Sending stays a separate, still off, switch.
      expect(feed.enabled, isFalse);
    });

    test('contacts appear, update in place and go when stale', () async {
      var changes = 0;
      feed.addListener(() => changes++);
      await feed.setReceiveEnabled(true);
      feed.handleDatagram(_event());
      feed.handleDatagram(_event(uid: 'marker-1', type: 'b-m-p-s-m'));
      expect(feed.receivedContacts, hasLength(2));
      expect(feed.lastReceivedAt, now);

      feed.handleDatagram(_event(lat: 44.5));
      expect(feed.receivedContacts, hasLength(2));
      expect(feed.receivedContacts.firstWhere((c) => !c.isMarker).lat, 44.5);
      expect(changes, greaterThan(2));

      now = now.add(const Duration(minutes: 6));
      expect(feed.receivedContacts, isEmpty);
    });

    test('an already stale event removes the contact', () async {
      await feed.setReceiveEnabled(true);
      feed.handleDatagram(_event());
      feed.handleDatagram(_event(time: now.subtract(const Duration(hours: 1))));
      expect(feed.receivedContacts, isEmpty);
    });

    test('a far off stale time is capped', () async {
      await feed.setReceiveEnabled(true);
      feed.handleDatagram(_event(staleAfter: const Duration(days: 365)));
      now = now.add(TakFeedService.maxReceivedAge);
      expect(feed.receivedContacts, isEmpty);
    });

    test('a flood of contacts is capped', () async {
      await feed.setReceiveEnabled(true);
      for (var i = 0; i < TakFeedService.maxReceived + 50; i++) {
        feed.handleDatagram(_event(uid: 'flood-$i'));
      }
      expect(feed.receivedContacts, hasLength(TakFeedService.maxReceived));
    });

    test('turning it off stops listening and clears the map', () async {
      await feed.setReceiveEnabled(true);
      feed.handleDatagram(_event());
      await feed.setReceiveEnabled(false);
      expect(stops, 1);
      expect(feed.receivedContacts, isEmpty);
    });

    test('a port that cannot be opened is reported', () async {
      failListen = true;
      await feed.setReceiveEnabled(true);
      expect(feed.receiveError, contains('in use'));
      expect(feed.receivedContacts, isEmpty);
    });

    test('the choice is remembered', () async {
      await feed.setReceivePort(8087);
      await feed.setReceiveEnabled(true);
      final next = TakFeedService(
        connector: MeshCoreConnector.new,
        send: (_, _, _) async {},
        listen: (port, _) async {
          listeningOn.add(port);
          return () async {};
        },
      )..load();
      await pumpEventQueue();
      expect(next.receiveEnabled, isTrue);
      expect(next.receivePort, 8087);
      expect(listeningOn, [8087, 8087]);
      next.dispose();
    });
  });
}
