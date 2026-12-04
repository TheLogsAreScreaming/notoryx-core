import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../l10n/l10n.dart';
import '../screens/bastion_setup_screen.dart';
import '../screens/channel_directory_screen.dart';
import '../screens/connection_setup_screen.dart';
import '../screens/team_config_screen.dart';
import '../storage/prefs_manager.dart';
import '../theme/mesh_theme.dart';
import 'tactical_glass_panel.dart';

/// Which first steps are done. Connecting and testing are remembered once
/// done; channels are counted live.
class GettingStartedProgress {
  const GettingStartedProgress({
    required this.connected,
    required this.joinedChannels,
    required this.tested,
  });

  final bool connected;
  final bool joinedChannels;
  final bool tested;

  int get done => [connected, joinedChannels, tested].where((d) => d).length;
  bool get complete => done == 3;
}

/// A short checklist on the first screen for a new install: connect a
/// radio, join local channels, send a test message. It goes away when all
/// three are done or when dismissed.
class GettingStartedCard extends StatefulWidget {
  const GettingStartedCard({super.key});

  static const dismissedKey = 'getting_started_dismissed';
  static const connectedKey = 'getting_started_connected';
  static const testedKey = 'getting_started_tested';

  @override
  State<GettingStartedCard> createState() => _GettingStartedCardState();
}

class _GettingStartedCardState extends State<GettingStartedCard> {
  bool _flag(String key) {
    try {
      return PrefsManager.instance.getBool(key) ?? false;
    } on StateError {
      return false;
    }
  }

  Future<void> _set(String key) async {
    try {
      await PrefsManager.instance.setBool(key, true);
    } on StateError {
      // Storage not ready; the card shows again next time.
    }
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (_flag(GettingStartedCard.dismissedKey)) return const SizedBox.shrink();
    final connector = context.watch<MeshCoreConnector>();
    final l10n = context.l10n;
    if (connector.isConnected && !_flag(GettingStartedCard.connectedKey)) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _set(GettingStartedCard.connectedKey),
      );
    }
    // Someone who has already sent a message has nothing left to test.
    final tested =
        _flag(GettingStartedCard.testedKey) ||
        connector
            .recentlyMessagedContacts(within: const Duration(days: 3650))
            .isNotEmpty ||
        connector.channels.any(
          (c) => connector.getChannelMessages(c).any((m) => m.isOutgoing),
        );
    if (tested && !_flag(GettingStartedCard.testedKey)) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _set(GettingStartedCard.testedKey),
      );
    }
    final progress = GettingStartedProgress(
      connected:
          connector.isConnected || _flag(GettingStartedCard.connectedKey),
      joinedChannels: connector.channels.where((c) => !c.isEmpty).length >= 2,
      tested: tested,
    );
    if (progress.complete) return const SizedBox.shrink();

    void open(Widget screen) =>
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));

    Widget step(String key, bool done, String title, VoidCallback onTap) =>
        ListTile(
          key: ValueKey('getting-started-$key'),
          dense: true,
          contentPadding: EdgeInsets.zero,
          leading: Icon(
            done ? Icons.check_circle_rounded : Icons.radio_button_unchecked,
            color: done ? MeshPalette.signal : MeshPalette.ink4,
          ),
          title: Text(
            title,
            style: TextStyle(
              color: done ? MeshPalette.ink3 : MeshPalette.ink,
              decoration: done ? TextDecoration.lineThrough : null,
            ),
          ),
          trailing: done ? null : const Icon(Icons.chevron_right),
          onTap: done ? null : onTap,
        );

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        MeshSpace.lg,
        0,
        MeshSpace.lg,
        MeshSpace.md,
      ),
      child: TacticalGlassPanel(
        padding: const EdgeInsets.fromLTRB(16, 8, 4, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.gettingStarted_title(progress.done),
                    style: TextStyle(
                      color: MeshPalette.ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                IconButton(
                  key: const ValueKey('getting-started-dismiss'),
                  tooltip: l10n.common_close,
                  icon: const Icon(Icons.close, size: 18),
                  onPressed: () => _set(GettingStartedCard.dismissedKey),
                ),
              ],
            ),
            step(
              'connect',
              progress.connected,
              l10n.gettingStarted_connect,
              () => openConnectionSetup(context),
            ),
            step(
              'channels',
              progress.joinedChannels,
              l10n.gettingStarted_channels,
              () => open(const ChannelDirectoryScreen()),
            ),
            step('test', progress.tested, l10n.gettingStarted_test, () {
              _set(GettingStartedCard.testedKey);
              open(const BastionSetupScreen());
            }),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                key: const ValueKey('getting-started-team-code'),
                icon: const Icon(Icons.qr_code_scanner, size: 18),
                label: Text(l10n.gettingStarted_teamCode),
                onPressed: () =>
                    open(const TeamConfigScreen(startOnReceive: true)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
