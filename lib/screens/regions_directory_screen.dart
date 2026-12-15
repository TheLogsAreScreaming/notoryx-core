import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../storage/region_store.dart';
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
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.regionsDirectory_title),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          ListTile(
            key: const ValueKey('regions-directory-regions'),
            leading: const Icon(Icons.landscape),
            title: Text(l10n.settings_regionSettings),
            subtitle: Text(
              _regionCount == 0
                  ? l10n.regionsDirectory_none
                  : l10n.regionsDirectory_saved(_regionCount),
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _open(const RegionManagementScreen()),
          ),
          const Divider(height: 1, indent: 16),
          ListTile(
            key: const ValueKey('regions-directory-setup'),
            leading: const Icon(Icons.account_tree_outlined),
            title: Text(l10n.regionSetup_title),
            subtitle: Text(l10n.regionsDirectory_setupHint),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _open(const RegionSetupScreen()),
          ),
          const Divider(height: 1, indent: 16),
          ListTile(
            key: const ValueKey('regions-directory-channels'),
            leading: const Icon(Icons.travel_explore),
            title: Text(l10n.channelDirectory_title),
            subtitle: Text(l10n.channelDirectory_subtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _open(const ChannelDirectoryScreen()),
          ),
        ],
      ),
    );
  }
}
