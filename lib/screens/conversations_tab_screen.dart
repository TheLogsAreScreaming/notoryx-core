import 'package:flutter/material.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../connector/meshcore_protocol.dart';
import '../l10n/l10n.dart';
import '../models/channel.dart';
import '../models/channel_message.dart';
import '../models/contact.dart';
import '../models/inbox_entry.dart';
import '../models/message.dart';
import '../storage/draft_store.dart';
import '../storage/pinned_chats_store.dart';
import '../theme/mesh_theme.dart';
import '../utils/disconnect_navigation_mixin.dart';
import '../utils/emoji_utils.dart';
import '../utils/main_tab_navigation.dart';
import '../widgets/app_bar.dart';
import '../widgets/ember_backdrop.dart';
import '../widgets/glass_node_card.dart';
import '../widgets/node_avatar.dart';
import '../widgets/quick_switch_bar.dart';
import '../widgets/sync_progress_overlay.dart';
import 'channel_chat_screen.dart';
import 'channels_screen.dart';
import 'chat_screen.dart';

/// The last message of a conversation, leaving out repeater CLI traffic.
Message? lastChatMessage(List<Message> messages) {
  for (var i = messages.length - 1; i >= 0; i--) {
    if (!messages[i].isCli) return messages[i];
  }
  return null;
}

/// The contacts the chats list shows: those you have exchanged messages with
/// (or that have unread ones), newest first. A search also finds people you
/// haven't messaged yet, after the conversations, so a chat can be started
/// from here; repeaters, rooms and sensors only ever show once messaged.
List<Contact> conversationContacts({
  required Iterable<Contact> contacts,
  required List<Message> Function(Contact) messagesOf,
  required int Function(Contact) unreadOf,
  String search = '',
}) {
  final query = search.trim().toLowerCase();
  final chats = <({Contact contact, DateTime at})>[];
  final others = <Contact>[];
  for (final contact in contacts) {
    if (query.isNotEmpty && !contact.name.toLowerCase().contains(query)) {
      continue;
    }
    final last = lastChatMessage(messagesOf(contact));
    if (last != null) {
      chats.add((contact: contact, at: last.timestamp));
    } else if (unreadOf(contact) > 0) {
      chats.add((contact: contact, at: contact.lastMessageAt));
    } else if (query.isNotEmpty && contact.type == advTypeChat) {
      others.add(contact);
    }
  }
  chats.sort((a, b) => b.at.compareTo(a.at));
  others.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
  return [for (final chat in chats) chat.contact, ...others];
}

class ConversationsTabScreen extends StatefulWidget {
  final bool hideBackButton;

  const ConversationsTabScreen({super.key, this.hideBackButton = false});

  @override
  State<ConversationsTabScreen> createState() => _ConversationsTabScreenState();
}

class _ConversationsTabScreenState extends State<ConversationsTabScreen>
    with DisconnectNavigationMixin, ChannelActionsMixin {
  final TextEditingController _searchController = TextEditingController();
  bool _searchOpen = false;
  String _searchText = '';
  InboxFilter _filter = InboxFilter.all;
  Set<String> _pinned = {};
  String? _pinnedFor;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) loadChannelCommunities();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MeshCoreConnector>(
      builder: (context, connector, _) {
        if (!checkConnectionAndNavigate(connector)) {
          return const SizedBox.shrink();
        }

        final query = _searchText.trim().toLowerCase();
        final self = connector.selfPublicKeyHex;
        if (_pinnedFor != self) {
          _pinnedFor = self;
          _pinned = PinnedChatsStore.load(self);
        }
        final directs = [
          for (final contact in conversationContacts(
            contacts: connector.contacts,
            messagesOf: connector.getMessages,
            unreadOf: connector.getUnreadCountForContact,
            search: _searchText,
          ))
            _directEntry(connector, contact),
        ];
        final channels = [
          for (final channel in connector.channels)
            if (!channel.isEmpty &&
                (query.isEmpty ||
                    _channelName(
                      context,
                      channel,
                    ).toLowerCase().contains(query)))
              _channelEntry(connector, channel),
        ];
        final unreadTotal = [
          ...directs,
          ...channels,
        ].where((e) => e.countsAsUnread).length;
        final entries = sortInbox(
          directs: directs,
          channels: channels,
          filter: _filter,
        );
        final hits = _messageHits(connector, query);

        final isTab = widget.hideBackButton;
        final l10n = context.l10n;

        return PopScope(
          canPop: !isTab || !connector.isConnected,
          child: EmberBackdrop(
            scene: EmberScene.chats,
            child: Scaffold(
              backgroundColor: Colors.transparent,
              appBar: AppBar(
                backgroundColor: Colors.transparent,
                surfaceTintColor: Colors.transparent,
                scrolledUnderElevation: 0,
                title: _searchOpen
                    ? TextField(
                        controller: _searchController,
                        autofocus: true,
                        style: const TextStyle(fontSize: 16),
                        decoration: InputDecoration(
                          hintText: l10n.messages_searchHint,
                          border: InputBorder.none,
                        ),
                        onChanged: (v) => setState(() => _searchText = v),
                      )
                    : AppBarTitle(l10n.nav_chats),
                centerTitle: true,
                automaticallyImplyLeading: !isTab,
                bottom: const SyncProgressAppBarBottom(),
                actions: [
                  if (!_searchOpen)
                    IconButton(
                      key: const ValueKey('chats-add-channel'),
                      icon: const Icon(Icons.add),
                      tooltip: l10n.channels_addChannel,
                      onPressed: showAddChannel,
                    ),
                  if (_searchOpen)
                    IconButton(
                      icon: const Icon(Icons.close),
                      tooltip: l10n.messages_closeSearch,
                      onPressed: () => setState(() {
                        _searchOpen = false;
                        _searchController.clear();
                        _searchText = '';
                      }),
                    )
                  else
                    IconButton(
                      icon: const Icon(Icons.search),
                      tooltip: l10n.messages_search,
                      onPressed: () => setState(() => _searchOpen = true),
                    ),
                ],
              ),
              body: Column(
                children: [
                  _FilterBar(
                    selected: _filter,
                    unread: unreadTotal,
                    onSelected: (f) => setState(() => _filter = f),
                  ),
                  Expanded(
                    child: entries.isEmpty && hits.isEmpty
                        ? (_searchText.isNotEmpty
                              ? _EmptySearch(message: l10n.messages_noMatches)
                              : _filter == InboxFilter.unread
                              ? _EmptySearch(message: l10n.messages_noneUnread)
                              : _EmptyState(
                                  message: l10n.messages_empty,
                                  hint: l10n.messages_emptyHint,
                                ))
                        : ListView.builder(
                            padding: const EdgeInsets.only(top: 4, bottom: 88),
                            itemCount:
                                entries.length +
                                (hits.isEmpty ? 0 : hits.length + 1),
                            itemBuilder: (context, index) {
                              if (index == entries.length) {
                                return _SectionLabel(l10n.messages_inMessages);
                              }
                              if (index > entries.length) {
                                final hit = hits[index - entries.length - 1];
                                return _HitTile(
                                  hit: hit,
                                  title: hit.channel != null
                                      ? _channelName(context, hit.channel!)
                                      : hit.contact!.name,
                                  onTap: () => hit.channel != null
                                      ? _openChannel(
                                          context,
                                          connector,
                                          hit.channel!,
                                        )
                                      : _openChat(
                                          context,
                                          connector,
                                          hit.contact!,
                                        ),
                                );
                              }
                              final entry = entries[index];
                              return _swipeable(
                                connector,
                                entry,
                                _InboxTile(
                                  key: ValueKey(
                                    entry.isChannel
                                        ? 'inbox-channel-${entry.channel!.index}'
                                        : 'inbox-direct-${entry.contact!.publicKeyHex}',
                                  ),
                                  entry: entry,
                                  title: entry.isChannel
                                      ? _channelName(context, entry.channel!)
                                      : entry.contact!.name,
                                  onLongPress: () =>
                                      _showRowActions(connector, entry),
                                  onTap: () => entry.isChannel
                                      ? _openChannel(
                                          context,
                                          connector,
                                          entry.channel!,
                                        )
                                      : _openChat(
                                          context,
                                          connector,
                                          entry.contact!,
                                        ),
                                ),
                              );
                            },
                          ),
                  ),
                  if (isTab) QuickSwitchBar(current: MainTab.chats),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  String _channelName(BuildContext context, Channel channel) =>
      channel.name.isEmpty
      ? context.l10n.channels_channelIndex(channel.index)
      : channel.name;

  /// Messages in any conversation whose text holds [query], newest first.
  List<InboxMessageHit> _messageHits(
    MeshCoreConnector connector,
    String query,
  ) {
    if (query.length < 2) return const [];
    final hits = <InboxMessageHit>[];
    for (final contact in connector.contacts) {
      for (final m in connector.getMessages(contact)) {
        if (!m.isCli && m.text.toLowerCase().contains(query)) {
          hits.add(
            InboxMessageHit(
              contact: contact,
              text: m.text,
              at: m.timestamp,
              outgoing: m.isOutgoing,
            ),
          );
        }
      }
    }
    for (final channel in connector.channels) {
      if (channel.isEmpty) continue;
      for (final m in connector.getChannelMessages(channel)) {
        if (m.text.toLowerCase().contains(query)) {
          hits.add(
            InboxMessageHit(
              channel: channel,
              text: m.text,
              at: m.timestamp,
              sender: m.isOutgoing ? null : m.senderName,
              outgoing: m.isOutgoing,
            ),
          );
        }
      }
    }
    return newestHits(hits);
  }

  void _togglePin(MeshCoreConnector connector, InboxEntry entry) {
    setState(() {
      if (!_pinned.remove(entry.pinId)) _pinned.add(entry.pinId);
    });
    PinnedChatsStore.save(connector.selfPublicKeyHex, _pinned);
  }

  void _markRead(MeshCoreConnector connector, InboxEntry entry) {
    if (entry.isChannel) {
      connector.markChannelRead(entry.channel!.index);
    } else {
      connector.markContactRead(entry.contact!.publicKeyHex);
    }
  }

  /// Swipe toward the end to mark a row read, toward the start to pin it.
  /// The same two actions are on the long press sheet for anyone who can't
  /// swipe.
  Widget _swipeable(
    MeshCoreConnector connector,
    InboxEntry entry,
    Widget child,
  ) {
    final l10n = context.l10n;
    return Dismissible(
      key: ValueKey('swipe-${entry.pinId}'),
      direction: entry.unread > 0
          ? DismissDirection.horizontal
          : DismissDirection.endToStart,
      confirmDismiss: (direction) async {
        if (direction == DismissDirection.startToEnd) {
          _markRead(connector, entry);
        } else {
          _togglePin(connector, entry);
        }
        return false;
      },
      background: _SwipeHint(
        icon: Icons.done_all,
        label: l10n.messages_markRead,
        atStart: true,
      ),
      secondaryBackground: _SwipeHint(
        icon: entry.pinned ? Icons.push_pin_outlined : Icons.push_pin,
        label: entry.pinned ? l10n.messages_unpin : l10n.messages_pin,
        atStart: false,
      ),
      child: child,
    );
  }

  List<Widget> _rowActions(
    BuildContext sheetContext,
    MeshCoreConnector connector,
    InboxEntry entry,
  ) => [
    ListTile(
      key: const ValueKey('chat-action-pin'),
      leading: Icon(entry.pinned ? Icons.push_pin_outlined : Icons.push_pin),
      title: Text(
        entry.pinned
            ? sheetContext.l10n.messages_unpin
            : sheetContext.l10n.messages_pin,
      ),
      onTap: () {
        Navigator.pop(sheetContext);
        _togglePin(connector, entry);
      },
    ),
    if (entry.unread > 0)
      ListTile(
        key: const ValueKey('chat-action-read'),
        leading: const Icon(Icons.done_all),
        title: Text(sheetContext.l10n.messages_markRead),
        onTap: () {
          Navigator.pop(sheetContext);
          _markRead(connector, entry);
        },
      ),
  ];

  void _showRowActions(MeshCoreConnector connector, InboxEntry entry) {
    if (entry.isChannel) {
      showChannelOptions(
        entry.channel!,
        extra: (sheetContext) => _rowActions(sheetContext, connector, entry),
      );
      return;
    }
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: _rowActions(sheetContext, connector, entry),
        ),
      ),
    );
  }

  InboxEntry _directEntry(MeshCoreConnector connector, Contact contact) {
    final last = lastChatMessage(connector.getMessages(contact));
    final unread = connector.getUnreadCountForContact(contact);
    return InboxEntry.direct(
      contact,
      preview: last?.text ?? '',
      outgoing: last?.isOutgoing ?? false,
      at: last?.timestamp ?? (unread > 0 ? contact.lastMessageAt : null),
      unread: unread,
      pinned: _pinned.contains(inboxPinId(contact: contact)),
      draft: DraftStore.load(
        DraftStore.contactKey(connector.selfPublicKeyHex, contact.publicKeyHex),
      ),
    );
  }

  InboxEntry _channelEntry(MeshCoreConnector connector, Channel channel) {
    final messages = connector.getChannelMessages(channel);
    final ChannelMessage? last = messages.isEmpty ? null : messages.last;
    return InboxEntry.channel(
      channel,
      preview: last?.text ?? '',
      sender: last == null || last.isOutgoing ? null : last.senderName,
      outgoing: last?.isOutgoing ?? false,
      at: last?.timestamp,
      unread: connector.getUnreadCountForChannel(channel),
      muted: connector.isChannelMuted(channel),
      pinned: _pinned.contains(inboxPinId(channel: channel)),
      draft: DraftStore.load(
        DraftStore.channelKey(connector.selfPublicKeyHex, channel.index),
      ),
    );
  }

  void _openChannel(
    BuildContext context,
    MeshCoreConnector connector,
    Channel channel,
  ) {
    final unread = connector.getUnreadCountForChannelIndex(channel.index);
    connector.markChannelRead(channel.index);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            ChannelChatScreen(channel: channel, initialUnreadCount: unread),
      ),
    ).then((_) {
      if (mounted) setState(() {});
    });
  }

  void _openChat(
    BuildContext context,
    MeshCoreConnector connector,
    Contact contact,
  ) {
    final unread = connector.getUnreadCountForContactKey(contact.publicKeyHex);
    connector.markContactRead(contact.publicKeyHex);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            ChatScreen(contact: contact, initialUnreadCount: unread),
      ),
    ).then((_) {
      if (mounted) setState(() {});
    });
  }
}

/// All, Unread, Direct and Channels, as one row of chips.
class _FilterBar extends StatelessWidget {
  const _FilterBar({
    required this.selected,
    required this.unread,
    required this.onSelected,
  });

  final InboxFilter selected;
  final int unread;
  final ValueChanged<InboxFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final labels = {
      InboxFilter.all: l10n.messages_filterAll,
      InboxFilter.unread: unread > 0
          ? l10n.messages_filterWithUnread(l10n.contacts_unread, unread)
          : l10n.contacts_unread,
      InboxFilter.direct: l10n.messages_filterDirect,
      InboxFilter.channels: l10n.messages_filterChannels,
    };
    return SizedBox(
      height: 48,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: [
          for (final filter in InboxFilter.values)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: Center(
                child: ChoiceChip(
                  key: ValueKey('chats-filter-${filter.name}'),
                  label: Text(labels[filter]!),
                  selected: filter == selected,
                  showCheckmark: false,
                  onSelected: (_) => onSelected(filter),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// A channel wears a rounded square, a person a circle, so the two are
/// told apart by shape and not by colour alone.
class _ChannelMark extends StatelessWidget {
  const _ChannelMark({required this.channel});

  final Channel channel;

  @override
  Widget build(BuildContext context) {
    final color = MeshPalette.hue(channel.index);
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.55)),
      ),
      child: Icon(
        channel.isPublicChannel ? Icons.public : Icons.tag,
        size: 22,
        color: color,
      ),
    );
  }
}

class _InboxTile extends StatelessWidget {
  final InboxEntry entry;
  final String title;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  const _InboxTile({
    super.key,
    required this.entry,
    required this.title,
    required this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final unreadCount = entry.unread;
    // A muted channel keeps a dimmed count but none of the unread emphasis.
    final hasUnread = entry.countsAsUnread;
    final showCount = unreadCount > 0;
    final contact = entry.contact;

    final timeLabel = entry.at != null && entry.preview.isNotEmpty
        ? _inboxTime(context, entry.at!)
        : '';

    final draft = entry.draft;
    final String previewText;
    if (draft != null) {
      previewText = l10n.messages_draft(draft);
    } else if (entry.preview.isEmpty) {
      previewText = '';
    } else if (entry.outgoing) {
      previewText = l10n.messages_you(entry.preview);
    } else if (entry.sender case final sender? when sender.isNotEmpty) {
      previewText = '$sender: ${entry.preview}';
    } else {
      previewText = entry.preview;
    }

    final emoji = contact == null ? null : firstEmoji(contact.name);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: GlassNodeCard(
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          onLongPress: onLongPress,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(8, 10, 12, 10),
            child: Row(
              children: [
                // An unread row carries a lit edge as well as bold text.
                Container(
                  width: 3,
                  height: 34,
                  margin: const EdgeInsetsDirectional.only(end: 8),
                  decoration: BoxDecoration(
                    color: hasUnread ? MeshPalette.signal : Colors.transparent,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                SizedBox(
                  width: 42,
                  height: 42,
                  child: contact == null
                      ? _ChannelMark(channel: entry.channel!)
                      : NodeAvatar(
                          nodeKey: contact.publicKeyHex,
                          name: contact.name,
                          size: 42,
                          icon: Icons.person_outline_rounded,
                          fallback: emoji != null
                              ? Text(
                                  emoji,
                                  style: const TextStyle(fontSize: 20),
                                )
                              : Icon(
                                  Icons.person_outline_rounded,
                                  size: 22,
                                  color: MeshPalette.ink3,
                                ),
                        ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontWeight: hasUnread
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                fontSize: 15,
                                color: scheme.onSurface,
                              ),
                            ),
                          ),
                          if (entry.pinned) ...[
                            const SizedBox(width: 6),
                            Icon(
                              Icons.push_pin,
                              key: const ValueKey('inbox-pinned'),
                              size: 14,
                              color: MeshPalette.ink3,
                              semanticLabel: l10n.messages_pinned,
                            ),
                          ],
                        ],
                      ),
                      if (previewText.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          previewText,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            color: draft != null
                                ? MeshPalette.warn
                                : hasUnread
                                ? scheme.onSurface
                                : MeshPalette.ink3,
                            fontStyle: draft != null ? FontStyle.italic : null,
                            fontWeight: hasUnread
                                ? FontWeight.w500
                                : FontWeight.normal,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (timeLabel.isNotEmpty)
                      Text(
                        timeLabel,
                        style: TextStyle(
                          fontSize: 12,
                          color: hasUnread
                              ? MeshPalette.signal
                              : MeshPalette.ink3,
                          fontWeight: hasUnread
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                      ),
                    if (showCount) ...[
                      const SizedBox(height: 4),
                      Semantics(
                        key: entry.muted
                            ? const ValueKey('inbox-muted-count')
                            : null,
                        label: entry.muted
                            ? '${l10n.messages_unreadCount(unreadCount)}, '
                                  '${l10n.channels_notifyMuted}'
                            : l10n.messages_unreadCount(unreadCount),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: hasUnread ? MeshPalette.signal : null,
                            border: hasUnread
                                ? null
                                : Border.all(color: scheme.outlineVariant),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: ExcludeSemantics(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Not colour alone: a muted count also
                                // carries the muted icon.
                                if (!hasUnread) ...[
                                  Icon(
                                    Icons.notifications_off,
                                    size: 11,
                                    color: scheme.onSurfaceVariant,
                                  ),
                                  const SizedBox(width: 3),
                                ],
                                Text(
                                  unreadCount > 999 ? '999+' : '$unreadCount',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w800,
                                    color: hasUnread
                                        ? Colors.black
                                        : scheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

String _inboxTime(BuildContext context, DateTime time) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final msgDay = DateTime(time.year, time.month, time.day);
  final diffDays = today.difference(msgDay).inDays;
  final locale = Localizations.localeOf(context).toString();

  if (diffDays == 0) {
    return DateFormat.Hm(locale).format(time);
  }
  if (diffDays == 1) {
    return context.l10n.messages_yesterday;
  }
  return DateFormat.Md(locale).format(time);
}

/// What a swipe will do, shown behind the row as it slides.
class _SwipeHint extends StatelessWidget {
  const _SwipeHint({
    required this.icon,
    required this.label,
    required this.atStart,
  });

  final IconData icon;
  final String label;
  final bool atStart;

  @override
  Widget build(BuildContext context) {
    final color = MeshPalette.signal;
    return Container(
      alignment: atStart
          ? AlignmentDirectional.centerStart
          : AlignmentDirectional.centerEnd,
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(color: color, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 14, 20, 4),
      child: Semantics(
        header: true,
        child: Text(
          text.toUpperCase(),
          style: TextStyle(
            fontSize: 11.5,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w700,
            color: MeshPalette.ink3,
          ),
        ),
      ),
    );
  }
}

/// A message found by searching, under the conversation it belongs to.
class _HitTile extends StatelessWidget {
  const _HitTile({required this.hit, required this.title, required this.onTap});

  final InboxMessageHit hit;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final String text;
    if (hit.outgoing) {
      text = l10n.messages_you(hit.text);
    } else if (hit.sender case final sender? when sender.isNotEmpty) {
      text = '$sender: ${hit.text}';
    } else {
      text = hit.text;
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
      child: GlassNodeCard(
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(14, 9, 12, 9),
            child: Row(
              children: [
                Icon(
                  hit.channel != null
                      ? Icons.tag
                      : Icons.person_outline_rounded,
                  size: 18,
                  color: MeshPalette.ink3,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12, color: MeshPalette.ink3),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        text,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 14, color: scheme.onSurface),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  _inboxTime(context, hit.at),
                  style: TextStyle(fontSize: 12, color: MeshPalette.ink3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final String message;
  final String hint;

  const _EmptyState({required this.message, required this.hint});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.chat_bubble_outline,
              size: 48,
              color: scheme.onSurfaceVariant,
            ),
            const SizedBox(height: 16),
            Text(
              message,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: scheme.onSurface,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              hint,
              style: TextStyle(fontSize: 14, color: scheme.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptySearch extends StatelessWidget {
  final String message;

  const _EmptySearch({required this.message});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 15,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
