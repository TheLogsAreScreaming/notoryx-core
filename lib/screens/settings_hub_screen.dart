import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../l10n/l10n.dart';
import '../models/settings_group.dart';
import 'bastion_about_screen.dart';
import 'settings_screen.dart';

String settingsGroupTitle(AppLocalizations l10n, SettingsGroup group) =>
    switch (group) {
      SettingsGroup.radio => l10n.settingsHub_radio,
      SettingsGroup.messaging => l10n.settingsHub_messaging,
      SettingsGroup.locationSharing => l10n.settingsHub_locationSharing,
      SettingsGroup.notificationsBattery =>
        l10n.settingsHub_notificationsBattery,
      SettingsGroup.appearance => l10n.settingsHub_appearance,
      SettingsGroup.backupExport => l10n.settingsHub_backupExport,
      SettingsGroup.diagnostics => l10n.settingsHub_diagnostics,
    };

IconData _groupIcon(SettingsGroup group) => switch (group) {
  SettingsGroup.radio => Icons.radio,
  SettingsGroup.messaging => Icons.forum_outlined,
  SettingsGroup.locationSharing => Icons.share_location,
  SettingsGroup.notificationsBattery => Icons.notifications_outlined,
  SettingsGroup.appearance => Icons.palette_outlined,
  SettingsGroup.backupExport => Icons.save_outlined,
  SettingsGroup.diagnostics => Icons.terminal,
};

/// The first Settings page: one row per group, then About and the full list.
class SettingsHubScreen extends StatelessWidget {
  const SettingsHubScreen({super.key});

  void _open(BuildContext context, Widget screen) =>
      Navigator.push(context, MaterialPageRoute<void>(builder: (_) => screen));

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings_title), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          for (final group in SettingsGroup.values)
            ListTile(
              key: ValueKey('settings-group-${group.name}'),
              leading: Icon(_groupIcon(group)),
              title: Text(settingsGroupTitle(l10n, group)),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _open(context, SettingsScreen(group: group)),
            ),
          ListTile(
            key: const ValueKey('settings-group-about'),
            leading: const Icon(Icons.info_outline),
            title: Text(l10n.settings_about),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _open(context, const BastionAboutScreen()),
          ),
          const Divider(height: 24, indent: 16, endIndent: 16),
          ListTile(
            key: const ValueKey('settings-group-all'),
            leading: const Icon(Icons.list),
            title: Text(l10n.settingsHub_all),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _open(context, const SettingsScreen()),
          ),
        ],
      ),
    );
  }
}
