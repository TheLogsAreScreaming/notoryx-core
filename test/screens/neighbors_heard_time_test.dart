import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/screens/neighbors_screen.dart';

void main() {
  final now = DateTime.utc(2026, 12, 17, 14, 34);

  group('neighborHeardTimeKnown', () {
    test('a recent time is known', () {
      expect(neighborHeardTimeKnown(0, now), isTrue);
      expect(neighborHeardTimeKnown(90, now), isTrue);
      expect(neighborHeardTimeKnown(3 * 24 * 3600, now), isTrue);
    });

    test('a time from before the repeater clock was set is unknown', () {
      // About 22,520 hours: lands in May 2024, when radio clocks start.
      expect(neighborHeardTimeKnown(22520 * 3600 + 43 * 60, now), isFalse);
      expect(neighborHeardTimeKnown(22664 * 3600, now), isFalse);
    });

    test('the floor is the start of 2025', () {
      final atFloor = now.difference(neighborHeardFloor).inSeconds;
      expect(neighborHeardTimeKnown(atFloor, now), isTrue);
      expect(neighborHeardTimeKnown(atFloor + 1, now), isFalse);
    });

    test('a negative figure is unknown', () {
      expect(neighborHeardTimeKnown(-5, now), isFalse);
    });

    test('local and UTC clocks give the same answer', () {
      final local = now.toLocal();
      expect(neighborHeardTimeKnown(22520 * 3600, local), isFalse);
      expect(neighborHeardTimeKnown(3600, local), isTrue);
    });
  });
}
