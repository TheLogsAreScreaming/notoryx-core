import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/utils/contact_sections.dart';

void main() {
  final now = DateTime(2026, 6, 1, 12);
  ContactSection at(Duration ago, {bool favorite = false}) => contactSectionFor(
    isFavorite: favorite,
    lastSeen: now.subtract(ago),
    now: now,
  );

  test('sections follow how long ago a contact was heard', () {
    expect(at(const Duration(minutes: 14)), ContactSection.live);
    expect(at(const Duration(minutes: 15)), ContactSection.today);
    expect(at(const Duration(hours: 23)), ContactSection.today);
    expect(at(const Duration(hours: 24)), ContactSection.thisWeek);
    expect(at(const Duration(days: 6)), ContactSection.thisWeek);
    expect(at(const Duration(days: 7)), ContactSection.older);
  });

  test('a favorite stays in Favorites however old it is', () {
    expect(
      at(const Duration(days: 90), favorite: true),
      ContactSection.favorites,
    );
  });

  test('a clock ahead of this phone still counts as live', () {
    expect(at(const Duration(minutes: -5)), ContactSection.live);
  });

  test('rows keep order, skip empty sections and carry counts', () {
    final rows = buildContactSectionRows<int>([
      1,
      2,
      30,
      400,
    ], sectionOf: (n) => n < 10 ? ContactSection.live : ContactSection.older);
    expect(rows.map((r) => r.isHeader ? 'H${r.count}' : '${r.item}'), [
      'H2',
      '1',
      '2',
      'H2',
      '30',
      '400',
    ]);
    expect(rows.first.section, ContactSection.live);
  });

  test('a collapsed section keeps its header and count only', () {
    final rows = buildContactSectionRows<int>(
      [1, 2, 30],
      sectionOf: (n) => n < 10 ? ContactSection.live : ContactSection.older,
      collapsed: {ContactSection.live},
    );
    expect(rows.map((r) => r.isHeader ? 'H${r.count}' : '${r.item}'), [
      'H2',
      'H1',
      '30',
    ]);
  });

  test('flood paths sort after any direct hop count', () {
    expect(hopSortKey(0) < hopSortKey(6), isTrue);
    expect(hopSortKey(6) < hopSortKey(-1), isTrue);
  });
}
