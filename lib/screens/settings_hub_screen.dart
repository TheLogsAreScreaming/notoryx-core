import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../l10n/l10n.dart';
import '../models/settings_group.dart';
import '../theme/mesh_theme.dart';
import '../widgets/ember_backdrop.dart';
import '../widgets/glass_action_row.dart';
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
    return EmberBackdrop(
      scene: EmberScene.more,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          scrolledUnderElevation: 0,
          foregroundColor: MeshPalette.ink,
          title: Text(l10n.settings_title),
          centerTitle: true,
        ),
        body: ListView(
          padding: const EdgeInsets.only(
            top: MeshSpace.lg,
            bottom: MeshSpace.xxl,
          ),
          children: [
            for (final group in SettingsGroup.values)
              GlassActionRow(
                key: ValueKey('settings-group-${group.name}'),
                icon: _groupIcon(group),
                title: settingsGroupTitle(l10n, group),
                onTap: () => _open(context, SettingsScreen(group: group)),
              ),
            GlassActionRow(
              key: const ValueKey('settings-group-about'),
              icon: Icons.info_outline,
              title: l10n.settings_about,
              onTap: () => _open(context, const BastionAboutScreen()),
            ),
            const SizedBox(height: MeshSpace.lg),
            GlassActionRow(
              key: const ValueKey('settings-group-all'),
              icon: Icons.list,
              title: l10n.settingsHub_all,
              onTap: () => _open(context, const SettingsScreen()),
            ),
          ],
        ),
      ),
    );
  }
}
