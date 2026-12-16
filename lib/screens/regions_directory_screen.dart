import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../storage/region_store.dart';
import '../theme/mesh_theme.dart';
import '../widgets/ember_backdrop.dart';
import '../widgets/glass_action_row.dart';
import 'channel_directory_screen.dart';
import 'region_management_screen.dart';
import 'region_setup_screen.dart';

/// One place for regions and the channel directory. Each row shows its
/// current state under the title.
class RegionsDirectoryScreen extends StatefulWidget {
  const RegionsDirectoryScreen({super.key});

  @override
  State<RegionsDirectoryScreen> createState() => _RegionsDirectoryScreenState();
}

class _RegionsDirectoryScreenState extends State<RegionsDirectoryScreen> {
  int _regionCount = RegionStore().loadRegions().length;

  Future<void> _open(Widget screen) async {
    await Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => screen),
    );
    if (!mounted) return;
    setState(() => _regionCount = RegionStore().loadRegions().length);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return EmberBackdrop(
      scene: EmberScene.more,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          scrolledUnderElevation: 0,
          foregroundColor: MeshPalette.ink,
          title: Text(l10n.regionsDirectory_title),
          centerTitle: true,
        ),
        body: ListView(
          padding: const EdgeInsets.only(
            top: MeshSpace.lg,
            bottom: MeshSpace.xxl,
          ),
          children: [
            GlassActionRow(
              key: const ValueKey('regions-directory-regions'),
              icon: Icons.landscape,
              title: l10n.settings_regionSettings,
              subtitle: _regionCount == 0
                  ? l10n.regionsDirectory_none
                  : l10n.regionsDirectory_saved(_regionCount),
              onTap: () => _open(const RegionManagementScreen()),
            ),
            GlassActionRow(
              key: const ValueKey('regions-directory-setup'),
              icon: Icons.account_tree_outlined,
              title: l10n.regionSetup_title,
              subtitle: l10n.regionsDirectory_setupHint,
              onTap: () => _open(const RegionSetupScreen()),
            ),
            GlassActionRow(
              key: const ValueKey('regions-directory-channels'),
              icon: Icons.travel_explore,
              title: l10n.channelDirectory_title,
              subtitle: l10n.channelDirectory_subtitle,
              onTap: () => _open(const ChannelDirectoryScreen()),
            ),
          ],
        ),
      ),
    );
  }
}
