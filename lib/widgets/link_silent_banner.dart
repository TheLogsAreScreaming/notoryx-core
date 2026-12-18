import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../connector/radio_manager.dart';
import '../l10n/l10n.dart';
import '../theme/mesh_theme.dart';
import 'radio_list.dart';

/// A warning for each radio that is connected but silent, with a button to
/// drop the link and connect again. Shows nothing while every link answers.
class LinkSilentBanner extends StatelessWidget {
  const LinkSilentBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final active = context.watch<MeshCoreConnector>();
    final RadioManager? radios;
    try {
      radios = context.watch<RadioManager>();
    } on ProviderNotFoundException {
      return _banners(context, null, [active]);
    }
    final manager = radios;
    return ListenableBuilder(
      listenable: Listenable.merge(manager.radios),
      builder: (context, _) => _banners(context, manager, manager.radios),
    );
  }

  Widget _banners(
    BuildContext context,
    RadioManager? radios,
    List<MeshCoreConnector> all,
  ) {
    final silent = [
      for (final r in all)
        if (r.isLinkSilent) r,
    ];
    if (silent.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final radio in silent)
          _SilentRadio(
            key: ValueKey('link-silent-${radio.slot}'),
            radio: radio,
            name: radios == null
                ? radio.deviceDisplayName
                : radioLabel(context, radios, radio),
          ),
      ],
    );
  }
}

class _SilentRadio extends StatelessWidget {
  const _SilentRadio({super.key, required this.radio, required this.name});

  final MeshCoreConnector radio;
  final String name;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final since = radio.lastInboundAt;
    final time = since == null
        ? null
        : MaterialLocalizations.of(
            context,
          ).formatTimeOfDay(TimeOfDay.fromDateTime(since));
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
          padding: const EdgeInsets.fromLTRB(12, 10, 8, 6),
          decoration: BoxDecoration(
            color: MeshPalette.warnBg,
            borderRadius: BorderRadius.circular(MeshRadii.xs),
            border: Border.all(color: MeshPalette.warnLine),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.warning_amber_rounded, color: MeshPalette.warn),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.linkSilent_status,
                          style: TextStyle(
                            color: MeshPalette.warn,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          time == null
                              ? l10n.linkSilent_bodyNoTime(name)
                              : l10n.linkSilent_body(name, time),
                          style: TextStyle(color: MeshPalette.ink),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton.icon(
                  onPressed: () => unawaited(radio.reconnectSilentLink()),
                  icon: const Icon(Icons.refresh_rounded),
                  label: Text(l10n.linkSilent_reconnect),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
