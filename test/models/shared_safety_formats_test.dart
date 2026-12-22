// The safety messages every NOTORYX app sends, and how this app reads each
// one. The same list lives in the other apps' tests: a change here is a
// change to what they all agree on.
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/models/channel_notify_mode.dart';
import 'package:meshcore_open/models/field_ops.dart';
import 'package:meshcore_open/services/read_aloud_service.dart';

void main() {
  group('SOS', () {
    test('tagged SOS with a position', () {
      const text =
          '[NOTORYX SOS] Need help | 2026-12-19 14:05 UTC | '
          'Pos 47.12345,-122.54321 | Battery 80%';
      final alert = safetyAlertOf(text)!;
      expect(alert.kind, SafetyAlertKind.sos);
      expect(alert.mecp, isFalse);
      expect(alert.latitude, 47.12345);
      expect(alert.longitude, -122.54321);
      expect(isSosText(text), isTrue);
      expect(isRealSosText(text), isTrue);
    });

    test('tagged SOS with the radio advert position', () {
      const text =
          '[NOTORYX SOS] Need help | 2026-12-19 14:05 UTC | '
          'Radio advert 47.1234,8.5678 (may be stale) | Battery 82%';
      final alert = safetyAlertOf(text)!;
      expect(alert.kind, SafetyAlertKind.sos);
      expect(alert.latitude, 47.1234);
      expect(alert.longitude, 8.5678);
      expect(isRealSosText(text), isTrue);
    });

    test('tagged SOS with no position', () {
      const text =
          '[NOTORYX SOS] Need help | 2026-12-19 14:05 UTC | No position';
      final alert = safetyAlertOf(text)!;
      expect(alert.kind, SafetyAlertKind.sos);
      expect(alert.hasPosition, isFalse);
      expect(isRealSosText(text), isTrue);
    });

    test('the SOS this app builds reads back as an SOS', () {
      final text = sosText(
        DateTime.utc(2026, 12, 19, 14, 5),
        latitude: 47.1234,
        longitude: 8.5678,
        battery: 82,
      );
      expect(
        text,
        '[NOTORYX SOS] Need help | 2026-12-19 14:05 UTC | '
        'Radio advert 47.1234,8.5678 (may be stale) | Battery 82%',
      );
      expect(safetyAlertOf(text)!.kind, SafetyAlertKind.sos);
    });

    test('MECP beacon with a position and a note', () {
      const text = 'MECP/0/B01 P05 51.5007,-0.1246 fell on the ridge';
      final alert = safetyAlertOf(text)!;
      expect(alert.kind, SafetyAlertKind.sos);
      expect(alert.mecp, isTrue);
      expect(alert.latitude, 51.5007);
      expect(alert.longitude, -0.1246);
      expect(alert.note, 'fell on the ridge');
      expect(isMecpText(text), isTrue);
      expect(isRealSosText(text), isTrue);
      expect(
        beaconAlertText(text),
        'SOS | Position 51.5007,-0.1246 | fell on the ridge',
      );
    });

    test('MECP beacon with no extra codes or note', () {
      final alert = safetyAlertOf('MECP/0/B01 51.5007,-0.1246')!;
      expect(alert.kind, SafetyAlertKind.sos);
      expect(alert.latitude, 51.5007);
      expect(alert.note, isNull);
      expect(safetyAlertOf('MECP/0/B01')!.kind, SafetyAlertKind.sos);
      expect(safetyAlertOf('MECP/0/B01')!.hasPosition, isFalse);
    });

    test('a MECP drill is never a real SOS', () {
      const text = 'MECP/0/B01 D01 P05 51.5007,-0.1246';
      final alert = safetyAlertOf(text)!;
      expect(alert.kind, SafetyAlertKind.drill);
      expect(alert.mecp, isTrue);
      expect(alert.latitude, 51.5007);
      expect(isRealSosText(text), isFalse);
      expect(isMecpText(text), isTrue, reason: 'still never hidden');
      expect(beaconAlertText(text), startsWith('SOS drill.'));
    });
  });

  group('all clear', () {
    test('tagged', () {
      const text = '[NOTORYX SOS] All clear | 2026-12-19 14:40 UTC';
      final alert = safetyAlertOf(text)!;
      expect(alert.kind, SafetyAlertKind.allClear);
      expect(alert.hasPosition, isFalse);
      expect(isRealSosText(text), isFalse);
      expect(text, sosAllClearText(DateTime.utc(2026, 12, 19, 14, 40)));
    });

    test('MECP', () {
      const text = 'MECP/3/B03';
      final alert = safetyAlertOf(text)!;
      expect(alert.kind, SafetyAlertKind.allClear);
      expect(alert.mecp, isTrue);
      expect(isRealSosText(text), isFalse);
      expect(beaconAlertText(text), 'SOS all clear');
    });
  });

  group('check-ins', () {
    const stamp = '2026-12-19 13:00 UTC';
    // Text, the status this app reads, and whether it asks for help.
    const cases = [
      (
        "[NOTORYX Check-in] I'm OK | $stamp | Pos 47.12345,-122.54321 | "
            'Battery 80%',
        "I'm OK",
        false,
      ),
      ('[NOTORYX Check-in] At camp | $stamp', 'At camp', false),
      ('[NOTORYX Check-in] At Camp | $stamp', 'At camp', false),
      ('[NOTORYX Check-in] Delayed | $stamp | Battery 54%', 'Delayed', false),
      ('[NOTORYX Check-in] Heading back | $stamp', 'Heading back', false),
      (
        '[NOTORYX Check-in] Need help | $stamp | Pos 47.12345,-122.54321',
        'Need help',
        true,
      ),
      (
        '[NOTORYX Check-in] Pick me up | $stamp | Pos 47.12345,-122.54321 | '
            'Battery 30%',
        'Pick me up',
        true,
      ),
    ];
    for (final (text, status, urgent) in cases) {
      test(text.substring(0, text.indexOf(' | ')), () {
        expect(isCheckInText(text), isTrue);
        expect(checkInStatusOf(text), status);
        expect(checkInAsksForHelp(checkInStatusOf(text)!), urgent);
        expect(safetyAlertOf(text), isNull, reason: 'a check-in, not an SOS');
      });
    }

    test('this app sends the lowercase labels', () {
      expect(checkInLabels, contains('At camp'));
      expect(checkInLabels, contains('Heading back'));
      expect(checkInLabels, isNot(contains('At Camp')));
      expect(checkInLabels, isNot(contains('Heading Back')));
      final at = DateTime.utc(2026, 12, 19, 13);
      expect(checkInText('At camp', at), '[NOTORYX Check-in] At camp | $stamp');
      expect(
        checkInText('Heading back', at),
        '[NOTORYX Check-in] Heading back | $stamp',
      );
    });

    test('labels are read in any letter case', () {
      expect(canonicalCheckInLabel('HEADING BACK'), 'Heading back');
      expect(canonicalCheckInLabel('need HELP'), 'Need help');
      expect(checkInAsksForHelp('NEED HELP'), isTrue);
      expect(checkInAsksForHelp('pick me UP'), isTrue);
      expect(checkInAsksForHelp('at camp'), isFalse);
      expect(canonicalCheckInLabel('Running late'), 'Running late');
      expect(
        checkInStatusOf('[Bastion Check-in] Heading Back | $stamp'),
        'Heading back',
      );
    });
  });

  group('sweep request', () {
    test('current form', () {
      const text = '[NOTORYX Check-in] Are you OK? | 2026-12-19 13:00 UTC';
      expect(checkInStatusOf(text), areYouOkLabel);
      expect(checkInAsksForHelp(checkInStatusOf(text)!), isFalse);
    });

    test('the older form is read as the same question', () {
      const text = '[NOTORYX Check] Are you OK? | 2026-12-19 13:00 UTC';
      expect(checkInStatusOf(text), areYouOkLabel);
      expect(checkInStatusOf('[NOTORYX Check] are you ok?'), areYouOkLabel);
      // Nothing else was ever sent under that tag.
      expect(checkInStatusOf("[NOTORYX Check] I'm OK | x"), isNull);
    });
  });

  group('what is not a safety message', () {
    test('ordinary text and near misses', () {
      for (final text in [
        'see you at camp',
        'MECP is a format',
        'MECP/0/B02 51.5,-0.12',
        'MECP/1/B01 51.5,-0.12',
        'MECPX/0/B01',
        'the MECP/0/B01 code',
      ]) {
        expect(safetyAlertOf(text), isNull, reason: text);
        expect(isRealSosText(text), isFalse, reason: text);
      }
    });
  });

  group('alerts', () {
    test('a real SOS notifies on a mentions only channel', () {
      bool alerts(String text) => shouldNotifyForChannelMode(
        ChannelNotifyMode.mentionsOnly,
        text: text,
        selfName: 'Base',
      );
      expect(alerts('MECP/0/B01 P05 51.5007,-0.1246'), isTrue);
      expect(alerts('[NOTORYX SOS] Need help | x | No position'), isTrue);
      expect(alerts('MECP/0/B01 D01 P05 51.5007,-0.1246'), isFalse);
      expect(alerts('MECP/3/B03'), isFalse);
      expect(alerts('[NOTORYX SOS] All clear | x'), isFalse);
      expect(alerts('hello all'), isFalse);
      expect(
        shouldNotifyForChannelMode(
          ChannelNotifyMode.muted,
          text: 'MECP/0/B01 51.5007,-0.1246',
          selfName: 'Base',
        ),
        isFalse,
        reason: 'a muted channel stays muted',
      );
    });

    test('a beacon is read aloud as words', () {
      expect(
        spokenText('MECP/0/B01 P05 51.5007,-0.1246 fell on the ridge'),
        'S O S. Position 51.5007,-0.1246. fell on the ridge',
      );
      expect(spokenText('MECP/3/B03'), 'S O S all clear');
    });
  });
}
