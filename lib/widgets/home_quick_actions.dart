import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../l10n/l10n.dart';
import '../models/channel.dart';
import '../screens/channel_chat_screen.dart';
import '../screens/channels_screen.dart';
import '../screens/discovery_screen.dart';
import '../theme/mesh_theme.dart';
import 'instrument.dart';
import 'radio_overview_card.dart';

/// The everyday actions, one tap from the first screen: announce this
/// radio, open the Public channel, and look for nodes. Shown while a
/// radio is connected.
class HomeQuickActions extends StatelessWidget {
  const HomeQuickActions({super.key});

  /// The Public channel, if the radio has it.
  @visibleForTesting
  static Channel? publicChannel(List<Channel> channels) {
    for (final c in channels) {
      if (!c.isEmpty && c.isPublicChannel) return c;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final connector = context.watch<MeshCoreConnector>();
    final l10n = context.l10n;
    final public = publicChannel(connector.channels);

    void open(Widget screen) {
      HapticFeedback.selectionClick();
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        MeshSpace.lg,
        MeshSpace.md,
        MeshSpace.lg,
        0,
      ),
      child: Row(
        children: [
          Expanded(
            child: InstrumentButton(
              compact: true,
              key: const ValueKey('home-quick-announce'),
              label: l10n.homeQuick_announce,
              icon: Icons.campaign_outlined,
              onPressed: () {
                HapticFeedback.selectionClick();
                showAdvertChoice(context, connector);
              },
            ),
          ),
          const SizedBox(width: MeshSpace.sm),
          Expanded(
            child: InstrumentButton(
              compact: true,
              key: const ValueKey('home-quick-public'),
              label: public == null
                  ? l10n.channels_title
                  : l10n.channels_public,
              icon: Icons.forum_outlined,
              onPressed: () {
                if (public == null) {
                  open(const ChannelsScreen());
                  return;
                }
                final unread = connector.getUnreadCountForChannelIndex(
                  public.index,
                );
                connector.markChannelRead(public.index);
                open(
                  ChannelChatScreen(
                    channel: public,
                    initialUnreadCount: unread,
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: MeshSpace.sm),
          Expanded(
            child: InstrumentButton(
              compact: true,
              key: const ValueKey('home-quick-nodes'),
              label: l10n.bastion_nodes,
              icon: Icons.radar_rounded,
              onPressed: () => open(const DiscoveryScreen()),
            ),
          ),
        ],
      ),
    );
  }
}
