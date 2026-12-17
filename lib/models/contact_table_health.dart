import 'contact.dart';
import 'node_staleness.dart';

/// How full the radio's contact table is.
enum ContactTableLevel { ok, nearlyFull, full }

/// The radio's contact table use, judged against the limit it reports.
///
/// The radio holds a fixed number of contacts. Once full it either replaces
/// the least recently heard non-favorite ("overwrite oldest") or stops adding
/// contacts it hears, so the user is warned before that point.
class ContactTableHealth {
  const ContactTableHealth({
    required this.used,
    required this.max,
    required this.overwriteOldest,
  });

  /// Share of the table at which the warning starts.
  static const double nearlyFullFraction = 0.9;

  /// Contacts the radio currently holds.
  final int used;

  /// The most contacts the radio can hold.
  final int max;

  /// Whether the radio replaces its oldest contact when full.
  final bool overwriteOldest;

  /// Share of the table in use, from 0 to 1.
  double get fraction => max <= 0 ? 0 : (used / max).clamp(0, 1).toDouble();

  /// Share in use as a whole percentage, rounded down so 89.9% never reads
  /// as 90%.
  int get percent => (fraction * 100).floor();

  ContactTableLevel get level {
    if (max <= 0) return ContactTableLevel.ok;
    if (used >= max) return ContactTableLevel.full;
    if (fraction >= nearlyFullFraction) return ContactTableLevel.nearlyFull;
    return ContactTableLevel.ok;
  }

  /// Whether the user should be told about the table's fullness.
  bool get needsAttention => level != ContactTableLevel.ok;
}

/// How the Free up space list is ordered.
enum ContactRemovalSort { oldest, name, type }

/// Contacts worth removing to free space, in [sort] order. Oldest puts the
/// least recently heard first; type groups by node type, oldest first
/// within each.
///
/// Favorites are never suggested. The caller decides what to remove; nothing
/// here removes anything.
List<Contact> contactRemovalSuggestions(
  Iterable<Contact> contacts, {
  ContactRemovalSort sort = ContactRemovalSort.oldest,
}) {
  final candidates = [
    for (final c in contacts)
      if (!c.isFavorite) c,
  ];
  int byName(Contact a, Contact b) =>
      a.name.toLowerCase().compareTo(b.name.toLowerCase());
  int byHeard(Contact a, Contact b) {
    final heard = a.lastHeard.compareTo(b.lastHeard);
    return heard != 0 ? heard : byName(a, b);
  }

  candidates.sort(switch (sort) {
    ContactRemovalSort.oldest => byHeard,
    ContactRemovalSort.name => (a, b) {
      final name = byName(a, b);
      return name != 0 ? name : a.lastHeard.compareTo(b.lastHeard);
    },
    ContactRemovalSort.type => (a, b) {
      final type = a.type.compareTo(b.type);
      return type != 0 ? type : byHeard(a, b);
    },
  });
  return candidates;
}

/// The periods offered for selecting old contacts in one tap, in days.
const List<int> contactQuickSelectDays = [1, 3, 5, 7];

/// The periods offered for removing old contacts automatically, in days.
/// 0 is Off.
const List<int> autoRemoveOldNodesChoices = [0, 1, 3, 5, 7, 14, 30, 60, 90];

/// Contacts to remove automatically at [now]: not a favorite, with no unread
/// messages, and neither heard nor messaged within [days].
///
/// A contact whose last-heard time is unknown is kept, because nothing shows
/// it is old. Nothing is returned when [days] is not positive (Off).
List<Contact> contactsToAutoRemove(
  Iterable<Contact> contacts,
  DateTime now,
  int days, {
  bool Function(Contact contact)? hasUnread,
}) {
  if (days <= 0) return const [];
  final cutoff = now.subtract(Duration(days: days));
  return [
    for (final c in contacts)
      if (!c.isFavorite &&
          !(hasUnread?.call(c) ?? false) &&
          _knownBefore(c.lastHeardAt(now), now, cutoff) &&
          !c.lastMessageAt.isAfter(cutoff))
        c,
  ];
}

bool _knownBefore(DateTime time, DateTime now, DateTime cutoff) {
  final known = knownLastHeard(time, now);
  return known != null && known.isBefore(cutoff);
}
