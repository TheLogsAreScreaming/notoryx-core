import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/field_ops.dart';
import '../services/field_ops_service.dart';
import '../theme/mesh_theme.dart';

/// Shown when a contact has asked this phone "Are you OK?": one tap sends
/// them a check-in. Shows nothing otherwise.
class WelfareRequestCard extends StatelessWidget {
  const WelfareRequestCard({super.key});

  @override
  Widget build(BuildContext context) {
    final ops = context.watch<FieldOpsService>();
    final request = ops.welfareRequest;
    if (request == null) return const SizedBox.shrink();
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    Future<void> answer(String label) async {
      try {
        await ops.answerWelfare(label);
      } catch (e) {
        messenger.showSnackBar(SnackBar(content: Text('$e')));
      }
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        MeshSpace.lg,
        0,
        MeshSpace.lg,
        MeshSpace.sm,
      ),
      child: Semantics(
        liveRegion: true,
        container: true,
        child: Container(
          key: const ValueKey('welfare-request'),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: MeshPalette.warnBg,
            borderRadius: BorderRadius.circular(MeshRadii.xs),
            border: Border.all(color: MeshPalette.warnLine),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.sweep_requestTitle(request.name),
                style: TextStyle(
                  color: MeshPalette.ink,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                l10n.sweep_requestHint(request.name),
                style: TextStyle(color: MeshPalette.ink3, fontSize: 12),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  FilledButton(
                    key: const ValueKey('welfare-ok'),
                    onPressed: () => answer(checkInLabels[0]),
                    child: Text(l10n.checkIn_labelOk),
                  ),
                  OutlinedButton(
                    key: const ValueKey('welfare-help'),
                    onPressed: () => answer(needHelpLabel),
                    child: Text(l10n.checkIn_labelNeedHelp),
                  ),
                  TextButton(
                    onPressed: ops.dismissWelfare,
                    child: Text(l10n.sweep_dismiss),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
