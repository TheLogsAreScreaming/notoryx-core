/// Time sections for the contacts list, newest first.
enum ContactSection { favorites, live, today, thisWeek, older }

const liveWindow = Duration(minutes: 15);

ContactSection contactSectionFor({
  required bool isFavorite,
  required DateTime lastSeen,
  required DateTime now,
}) {
  if (isFavorite) return ContactSection.favorites;
  final age = now.difference(lastSeen);
  if (age < liveWindow) return ContactSection.live;
  if (age < const Duration(hours: 24)) return ContactSection.today;
  if (age < const Duration(days: 7)) return ContactSection.thisWeek;
  return ContactSection.older;
}

/// One row of the sectioned list: a header, or an item under one.
class ContactSectionRow<T> {
  final ContactSection section;
  final T? item;

  /// How many items the section holds. Set on header rows only.
  final int count;

  const ContactSectionRow.header(this.section, this.count) : item = null;
  const ContactSectionRow.item(this.section, T this.item) : count = 0;

  bool get isHeader => item == null;
}

/// Splits [items] into sections, keeping their order inside each one.
/// Empty sections are left out, and collapsed ones keep only their header.
List<ContactSectionRow<T>> buildContactSectionRows<T>(
  List<T> items, {
  required ContactSection Function(T item) sectionOf,
  Set<ContactSection> collapsed = const {},
}) {
  final bySection = <ContactSection, List<T>>{};
  for (final item in items) {
    bySection.putIfAbsent(sectionOf(item), () => []).add(item);
  }
  final rows = <ContactSectionRow<T>>[];
  for (final section in ContactSection.values) {
    final members = bySection[section];
    if (members == null) continue;
    rows.add(ContactSectionRow.header(section, members.length));
    if (collapsed.contains(section)) continue;
    for (final item in members) {
      rows.add(ContactSectionRow.item(section, item));
    }
  }
  return rows;
}

/// Hop count for sorting: direct paths first, flood (unknown) last.
int hopSortKey(int pathLength) => pathLength < 0 ? 1 << 20 : pathLength;
