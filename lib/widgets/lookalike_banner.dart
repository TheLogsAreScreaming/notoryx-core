import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/contact.dart';
import '../theme/mesh_theme.dart';

/// Warns in a chat that [contact]'s name imitates the favourite [trusted],
/// a different radio. A hint to check with the owner, not proof.
class LookalikeBanner extends StatelessWidget {
  const LookalikeBanner({
    super.key,
    required this.contact,
    required this.trusted,
  });

  final Contact contact;
  final Contact trusted;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      key: const ValueKey('lookalike-banner'),
      margin: const EdgeInsets.fromLTRB(12, 6, 12, 0),
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      decoration: BoxDecoration(
        color: MeshPalette.warnBg,
        border: Border.all(color: MeshPalette.warnLine),
        borderRadius: BorderRadius.circular(MeshRadii.md),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.content_copy_outlined, color: MeshPalette.warn, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.lookalike_title(trusted.name),
                  style: TextStyle(
                    color: MeshPalette.ink,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  l10n.lookalike_body(contact.name, trusted.name),
                  style: TextStyle(color: MeshPalette.ink2, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
