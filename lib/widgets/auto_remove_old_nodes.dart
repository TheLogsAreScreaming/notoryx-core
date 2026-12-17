import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../l10n/l10n.dart';
import '../models/contact_table_health.dart';
import '../services/app_settings_service.dart';

/// The period picker for removing old nodes automatically. Settings and the
/// Free up space sheet both show it, and both change the same setting.
class AutoRemoveOldNodesDropdown extends StatelessWidget {
  const AutoRemoveOldNodesDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsService = context.watch<AppSettingsService>();
    final days = settingsService.settings.autoRemoveOldNodesDays;
    return DropdownButton<int>(
      value: autoRemoveOldNodesChoices.contains(days) ? days : 0,
      underline: const SizedBox.shrink(),
      onChanged: (v) {
        if (v != null) setAutoRemoveOldNodes(context, settingsService, v);
      },
      items: [
        for (final d in autoRemoveOldNodesChoices)
          DropdownMenuItem(
            value: d,
            child: Text(
              d == 0 ? context.l10n.stale_off : context.l10n.stale_days(d),
            ),
          ),
      ],
    );
  }
}

/// Turning the setting on, or changing its period, says how many contacts go
/// right away and waits for a yes. Turning it off needs no question.
Future<void> setAutoRemoveOldNodes(
  BuildContext context,
  AppSettingsService settingsService,
  int days,
) async {
  if (days <= 0) {
    await settingsService.setAutoRemoveOldNodesDays(0);
    return;
  }
  final connector = context.read<MeshCoreConnector>();
  final l10n = context.l10n;
  final count = contactsToAutoRemove(
    connector.contacts,
    DateTime.now(),
    days,
    hasUnread: (c) => connector.getUnreadCountForContact(c) > 0,
  ).length;
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l10n.autoRemove_confirmTitle),
      content: Text(
        '${l10n.autoRemove_confirmBody(l10n.stale_days(days))}\n\n'
        '${connector.isConnected ? l10n.autoRemove_confirmNow(count) : l10n.autoRemove_confirmLater}',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text(l10n.common_cancel),
        ),
        FilledButton(
          key: const ValueKey('auto-remove-confirm'),
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(l10n.autoRemove_confirmYes),
        ),
      ],
    ),
  );
  if (ok != true) return;
  await settingsService.setAutoRemoveOldNodesDays(days);
  final removed = await connector.autoRemoveOldNodes();
  if (removed > 0 && context.mounted) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.contactTable_removed(removed))));
  }
}
