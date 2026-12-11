import 'channel.dart';
import 'contact.dart';

/// Which conversations the Chats list shows.
enum InboxFilter { all, unread, direct, channels }

/// One row of the Chats list: a direct chat or a channel.
class InboxEntry {
  const InboxEntry.direct(
    Contact this.contact, {
    this.preview = '',
    this.outgoing = false,
    this.at,
    this.unread = 0,
  }) : channel = null,
       sender = null,
       muted = false;

  const InboxEntry.channel(
    Channel this.channel, {
    this.preview = '',
    this.sender,
    this.outgoing = false,
    this.at,
    this.unread = 0,
    this.muted = false,
  }) : contact = null;

  final Contact? contact;
  final Channel? channel;

  /// The last message's text, or empty when there is none.
  final String preview;

  /// Who sent the last channel message, when it wasn't you.
  final String? sender;
  final bool outgoing;

  /// When the last message arrived; null when there are no messages.
  final DateTime? at;
  final int unread;

  /// Whether this is a channel the user muted. Its new messages still show
  /// as a dimmed count on its row, but don't count as unread anywhere else.
  final bool muted;

  /// Whether the row counts toward unread totals and the Unread filter.
  bool get countsAsUnread => unread > 0 && !muted;

  bool get isChannel => channel != null;
}

/// Rows for the Chats list. Conversations with messages come first, newest
/// first; then channels with no messages yet by name; then [directs] that
/// have no messages, in the order given (search results).
List<InboxEntry> sortInbox({
  required List<InboxEntry> directs,
  required List<InboxEntry> channels,
  InboxFilter filter = InboxFilter.all,
}) {
  bool keep(InboxEntry e) => switch (filter) {
    InboxFilter.all => true,
    InboxFilter.unread => e.countsAsUnread,
    InboxFilter.direct => !e.isChannel,
    InboxFilter.channels => e.isChannel,
  };
  final timed = <InboxEntry>[];
  final quietChannels = <InboxEntry>[];
  final quietDirects = <InboxEntry>[];
  for (final e in [...channels, ...directs]) {
    if (!keep(e)) continue;
    if (e.at != null) {
      timed.add(e);
    } else {
      (e.isChannel ? quietChannels : quietDirects).add(e);
    }
  }
  timed.sort((a, b) => b.at!.compareTo(a.at!));
  quietChannels.sort(
    (a, b) =>
        a.channel!.name.toLowerCase().compareTo(b.channel!.name.toLowerCase()),
  );
  return [...timed, ...quietChannels, ...quietDirects];
}
