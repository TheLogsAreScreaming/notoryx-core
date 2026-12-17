import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/repeater_regions.dart';
import '../theme/mesh_theme.dart';
import 'mesh_ui.dart';

enum _Problem { noReply, unsupported, notChanged, notSaved }

/// The regions a repeater carries, each with a switch for whether it forwards
/// that region's flood messages. Nothing is sent until the user asks.
class RepeaterRegionsCard extends StatefulWidget {
  const RepeaterRegionsCard({
    super.key,
    required this.send,
    required this.onAddRegion,
  });

  /// Runs a command on the repeater and returns its reply; throws when none
  /// comes.
  final Future<String> Function(String command) send;
  final Future<void> Function() onAddRegion;

  @override
  State<RepeaterRegionsCard> createState() => _RepeaterRegionsCardState();
}

class _RepeaterRegionsCardState extends State<RepeaterRegionsCard> {
  RepeaterRegionList? _list;

  /// Switches the user moved, by region name.
  final Map<String, bool> _edits = {};
  bool _busy = false;

  /// Changes the repeater made but hasn't stored, so a reboot loses them.
  bool _unsaved = false;
  _Problem? _problem;
  String _problemRegion = '';

  Future<String?> _trySend(String command) async {
    try {
      return await widget.send(command);
    } catch (e) {
      debugPrint('Regions: $command: $e');
      return null;
    }
  }

  static bool _isOk(String? reply) =>
      reply != null && reply.trim().toLowerCase().startsWith('ok');

  Future<void> _load() async {
    setState(() {
      _busy = true;
      _problem = null;
    });
    final reply = await _trySend('region');
    if (!mounted) return;
    var list = reply == null ? null : parseRepeaterRegions(reply);
    if (list != null && !list.complete) {
      final allowed = await _trySend('region list allowed');
      if (!mounted) return;
      final denied = await _trySend('region list denied');
      if (!mounted) return;
      list = list.merge(allowed, denied);
    }
    setState(() {
      _busy = false;
      if (list == null) {
        _problem = reply == null ? _Problem.noReply : _Problem.unsupported;
        return;
      }
      _list = list;
      _edits.clear();
    });
  }

  Future<void> _apply() async {
    setState(() {
      _busy = true;
      _problem = null;
    });
    for (final MapEntry(key: name, value: allow) in {..._edits}.entries) {
      final reply = await _trySend(regionFloodCommand(name, allow: allow));
      if (!mounted) return;
      if (!_isOk(reply)) {
        _problem = _Problem.notChanged;
        _problemRegion = name;
        break;
      }
      setState(() {
        _unsaved = true;
        _edits.remove(name);
        final list = _list!;
        _list = RepeaterRegionList(
          [
            for (final r in list.regions)
              r.name == name ? r.withFlood(allow) : r,
          ],
          complete: list.complete,
          outOfPlace: list.outOfPlace,
        );
      });
    }
    if (_unsaved) {
      final saved = _isOk(await _trySend('region save'));
      if (!mounted) return;
      if (saved) {
        _unsaved = false;
      } else {
        _problem ??= _Problem.notSaved;
      }
    }
    setState(() => _busy = false);
  }

  void _toggle(RepeaterRegion region, bool value) => setState(() {
    if (value == region.floodAllowed) {
      _edits.remove(region.name);
    } else {
      _edits[region.name] = value;
    }
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final small = TextStyle(fontSize: 12.5, color: scheme.onSurfaceVariant);
    final list = _list;
    final problem = switch (_problem) {
      null => null,
      _Problem.noReply => l10n.regionsCard_noReply,
      _Problem.unsupported => l10n.regionsCard_unsupported,
      _Problem.notChanged => l10n.regionsCard_notChanged(_problemRegion),
      _Problem.notSaved => l10n.regionsCard_notSaved,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          l10n.settings_regionSettings,
          trailing: _busy
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : IconButton(
                  icon: const Icon(Icons.refresh, size: 18),
                  tooltip: l10n.repeater_refresh,
                  visualDensity: VisualDensity.compact,
                  onPressed: _load,
                ),
        ),
        MeshCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (list == null)
                TextButton.icon(
                  onPressed: _busy ? null : _load,
                  icon: const Icon(Icons.download_outlined),
                  label: Text(l10n.regionsCard_read),
                )
              else ...[
                for (final region in list.regions) _row(region, small),
                const SizedBox(height: 8),
                Text(l10n.regionsCard_hint, style: small),
                if (_edits[unscopedRegion] == false) ...[
                  const SizedBox(height: 8),
                  Text(
                    l10n.regionSetup_denyUnscopedBody,
                    style: small.copyWith(color: MeshPalette.warn),
                  ),
                ],
                if (list.outOfPlace) ...[
                  const SizedBox(height: 8),
                  Text(l10n.regionsCard_outOfPlace, style: small),
                ],
                if (!list.complete) ...[
                  const SizedBox(height: 8),
                  Text(
                    l10n.regionsCard_incomplete,
                    style: small.copyWith(color: MeshPalette.warn),
                  ),
                ],
              ],
              if (problem != null) ...[
                const SizedBox(height: 8),
                Text(problem, style: small.copyWith(color: scheme.error)),
              ],
              if (list != null) ...[
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    FilledButton(
                      key: const ValueKey('regions-apply'),
                      onPressed: _busy || (_edits.isEmpty && !_unsaved)
                          ? null
                          : _apply,
                      child: Text(l10n.regionsCard_apply),
                    ),
                    TextButton(
                      key: const ValueKey('regions-revert'),
                      onPressed: _busy || _edits.isEmpty
                          ? null
                          : () => setState(_edits.clear),
                      child: Text(l10n.regionsCard_revert),
                    ),
                    TextButton(
                      onPressed: _busy ? null : widget.onAddRegion,
                      child: Text(l10n.settings_regionAddRegion),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _row(RepeaterRegion region, TextStyle small) {
    final l10n = context.l10n;
    return SwitchListTile(
      key: ValueKey('region-${region.name}'),
      dense: true,
      contentPadding: EdgeInsetsDirectional.only(
        start: region.depth.clamp(0, 8) * 14.0,
      ),
      title: Text(
        region.isUnscoped ? l10n.regionsCard_unscoped : region.name,
        style: TextStyle(
          fontSize: 15,
          fontWeight: _edits.containsKey(region.name)
              ? FontWeight.w700
              : FontWeight.w500,
        ),
      ),
      subtitle: region.isHome && !region.isUnscoped
          ? Text(l10n.regionsCard_home, style: small)
          : null,
      value: _edits[region.name] ?? region.floodAllowed,
      onChanged: _busy ? null : (value) => _toggle(region, value),
    );
  }
}
