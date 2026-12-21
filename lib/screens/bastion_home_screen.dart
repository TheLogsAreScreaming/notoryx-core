import 'dart:async';

import '../theme/mesh_theme.dart';
import '../widgets/back_keeps_running.dart';
import '../widgets/my_sensors_panel.dart';
import '../widgets/radio_stats_while_visible.dart';
import '../widgets/ember_backdrop.dart';
import '../widgets/holiday_scene.dart';
import '../widgets/notoryx_logo.dart';
import '../widgets/tactical_glass_panel.dart';
import '../widgets/glass_action_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../l10n/l10n.dart';
import '../services/field_ops_service.dart';
import '../models/field_ops.dart';
import '../helpers/direct_heard_name.dart';
import '../services/corescope.dart';
import '../models/direct_repeaters.dart';
import '../services/direct_repeater_service.dart';
import '../widgets/instrument.dart';
import '../widgets/regional_preset_banner.dart';
import 'bastion_about_screen.dart';
import 'bastion_field_ops_screen.dart';
import 'bastion_diagnostics_screen.dart';
import 'bastion_field_stats_screen.dart';
import 'bastion_map_hub_screen.dart';
import 'bastion_path_hub_screen.dart';
import 'bastion_repeater_tools_screen.dart';
import 'discovery_screen.dart';
import 'connection_setup_screen.dart';
import 'bastion_setup_screen.dart';
import '../widgets/sos_panel.dart';
import '../widgets/quick_trip_setup.dart';
import '../widgets/quick_switch_bar.dart';
import '../widgets/home_quick_actions.dart';
import '../widgets/getting_started_card.dart';
import '../widgets/link_silent_banner.dart';
import '../widgets/welfare_request_card.dart';
import '../widgets/radio_list.dart';
import '../utils/main_tab_navigation.dart';

class BastionHomeScreen extends StatelessWidget {
  const BastionHomeScreen({super.key});

  static String _transport(MeshCoreTransportType t) => switch (t) {
    MeshCoreTransportType.bluetooth => 'BLE',
    MeshCoreTransportType.usb => 'USB',
    MeshCoreTransportType.tcp => 'TCP',
  };

  @override
  Widget build(BuildContext context) {
    final c = context.watch<MeshCoreConnector>();
    final known = c.knownNodeCounts;
    final stats = c.latestRadioStats;
    final ops = context.watch<FieldOpsService>();
    final heardAll =
        context.watch<DirectRepeaterService?>()?.best() ?? const [];
    // The demo radio shows only its pretend mesh, never real readings.
    final demo = c.isDemoRadio;
    final heard = demo ? const <DirectHeard>[] : heardAll;
    final l10n = context.l10n;
    final online = c.isConnected;
    final checkInReason = checkInUnavailableReason(
      ready: ops.ready,
      storageError: ops.error != null,
      active: ops.trip.active,
      connected: online,
      busy: ops.busy,
      selectedContacts: ops.trip.members.length,
      availableContacts: ops.members.length,
      l10n: l10n,
    );
    void open(Widget screen) =>
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
    final volts = c.batteryMillivolts == null || !online
        ? '—'
        : (c.batteryMillivolts! / 1000).toStringAsFixed(2);
    final snr = stats == null || !online
        ? null
        : (stats.lastSnrDb as num).toDouble();
    final checkInHint =
        hardBlockReason(ops) ??
        (!hasCheckInContacts(ops)
            ? 'Tap to choose who gets your check-ins.'
            : !ops.trip.active
            ? 'Tap to start your trip and check in.'
            : checkInReason ??
                  (ops.latestDelivery == null
                      ? l10n.bastionHome_checkInHint
                      : l10n.bastionHome_lastCheckIn(
                          ops.latestDelivery!.headlineIn(l10n),
                        )));

    // Back on this first screen would close the app and drop the radio.
    return BackKeepsRunning(
      connected: online,
      child: RadioStatsWhileVisible(
        child: EmberBackdrop(
          scene: EmberScene.home,
          holidayCharacters: false,
          child: Scaffold(
            backgroundColor: Colors.transparent,
            bottomNavigationBar: const QuickSwitchBar(current: MainTab.home),
            body: SafeArea(
              child: ListView(
                padding: const EdgeInsets.only(bottom: MeshSpace.xxl),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      MeshSpace.lg,
                      MeshSpace.md,
                      MeshSpace.xs,
                      MeshSpace.md,
                    ),
                    child: Row(
                      children: [
                        const NotoryxLogo(size: 26),
                        const SizedBox(width: MeshSpace.sm),
                        Expanded(
                          child: Text(
                            online
                                ? c.deviceDisplayName
                                : l10n.scanner_notConnected,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: MeshPalette.ink,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Text(
                          c.isLinkSilent
                              ? '◐ ${_transport(c.activeTransport)}'
                              : online
                              ? '● ${_transport(c.activeTransport)}'
                              : '○ offline',
                          style: MeshTheme.mono(
                            fontSize: 12.5,
                            color: c.isLinkSilent
                                ? MeshPalette.warn
                                : online
                                ? MeshPalette.signal
                                : MeshPalette.ink4,
                          ),
                        ),
                        const RadioSwitcherButton(),
                        IconButton(
                          tooltip: l10n.bastionHome_aboutTooltip,
                          onPressed: () => open(const BastionAboutScreen()),
                          icon: Icon(
                            Icons.info_outline_rounded,
                            size: 20,
                            color: MeshPalette.ink4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const LinkSilentBanner(),
                  const WelfareRequestCard(),
                  const GettingStartedCard(),
                  const RegionalPresetBanner(),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: MeshSpace.lg,
                    ),
                    child: TacticalGlassPanel(
                      padding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 4,
                      ),
                      child: ReadoutStrip([
                        Readout(volts, l10n.radioOverview_battery),
                        Readout(
                          snr == null ? '—' : snr.toStringAsFixed(1),
                          'SNR',
                          color: snr == null
                              ? null
                              : MeshTheme.snrColor(snr, blocked: false),
                        ),
                        Readout(
                          stats == null || !online
                              ? '—'
                              : '${stats.lastRssiDbm}',
                          'RSSI',
                        ),
                        Readout(
                          '${known.total}',
                          l10n.bastion_nodes,
                          color: MeshPalette.secondary,
                        ),
                      ]),
                    ),
                  ),
                  // What the app remembers, which can be far more than the
                  // radio's own contact table holds.
                  if (known.total > 0)
                    GlassActionRow(
                      key: const ValueKey('home-known-nodes'),
                      icon: Icons.hub_outlined,
                      title: l10n.home_knownNodes(
                        known.chats,
                        known.repeaters,
                        known.rooms,
                      ),
                      subtitle: l10n.home_radioHolds(
                        c.contacts.length,
                        c.maxContacts,
                      ),
                      onTap: () => open(const DiscoveryScreen()),
                    ),
                  if (!online)
                    GlassActionRow(
                      icon: Icons.bluetooth_searching_rounded,
                      title: l10n.bastionHome_connectRadio,
                      subtitle: l10n.bastionHome_connectRadioHint,
                      titleColor: MeshPalette.accent,
                      onTap: () => openConnectionSetup(context),
                    ),
                  if (online) const HomeQuickActions(),
                  if (online && !demo) const MySensorsPanel(),
                  InstrumentLabel(l10n.routes_nearbyTitle),
                  if (heard.isEmpty)
                    GlassActionRow(
                      title: l10n.routes_nearbyEmptyTitle,
                      titleColor: MeshPalette.ink3,
                    )
                  else
                    for (final h in heard.take(3))
                      GlassActionRow(
                        title:
                            heardNameWithOnline(
                              c,
                              context.watch<AnalyzerService?>(),
                              h.id,
                            ) ??
                            l10n.routes_repeaterWithId(
                              directHeardShortId(h.id),
                            ),
                        trailing: SignalReadout(h.snrAverage),
                        onTap: () => open(const BastionPathHubScreen()),
                      ),
                  InstrumentLabel(l10n.fieldOps_tabTrip),
                  GlassActionRow(
                    title: ops.trip.active
                        ? ops.trip.name
                        : l10n.bastionHome_planYourTrip,
                    subtitle: [
                      l10n.bastionHome_tripSummary(
                        ops.trip.active
                            ? l10n.bastionHome_tripActive
                            : l10n.bastionHome_tripStopped,
                        '${ops.members.length}',
                        '${c.getTotalUnreadCount()}',
                      ),
                      if (ops.overdueNames.isNotEmpty)
                        l10n.fieldOps_quietTooLong(ops.overdueNames.join(', ')),
                    ].join(' • '),
                    onTap: () => open(const BastionFieldOpsScreen()),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      MeshSpace.lg,
                      MeshSpace.md,
                      MeshSpace.lg,
                      0,
                    ),
                    child: ops.shownSos.active
                        ? const SosPanel()
                        : Row(
                            children: [
                              Expanded(
                                child: InstrumentButton(
                                  key: const ValueKey('home-check-in'),
                                  label: l10n.shortcuts_checkIn,
                                  icon: Icons.check_circle_outline,
                                  // Only a missing radio or loading blocks this;
                                  // missing contacts or a stopped trip are sorted
                                  // out on tap.
                                  onPressed: hardBlockReason(ops) == null
                                      ? () {
                                          HapticFeedback.selectionClick();
                                          unawaited(_checkIn(context, ops));
                                        }
                                      : null,
                                ),
                              ),
                              const SizedBox(width: MeshSpace.sm),
                              const Expanded(child: SosPanel(compact: true)),
                            ],
                          ),
                  ),
                  if (!ops.shownSos.active)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        MeshSpace.lg,
                        MeshSpace.sm,
                        MeshSpace.lg,
                        0,
                      ),
                      child: Text(
                        joinHomeHints(checkInHint, sosHint(context, ops)),
                        style: TextStyle(
                          color: MeshPalette.ink3,
                          fontSize: 12.5,
                        ),
                      ),
                    ),
                  InstrumentLabel(l10n.bastionHome_fieldTools),
                  if (online)
                    GlassActionRow(
                      icon: Icons.monitor_heart_outlined,
                      iconColor: MeshPalette.hue(0),
                      title: l10n.bastionHome_liveDiagnostics,
                      onTap: () => open(const BastionDiagnosticsScreen()),
                    ),
                  if (!online)
                    GlassActionRow(
                      icon: Icons.radar_rounded,
                      iconColor: MeshPalette.hue(1),
                      title: l10n.bastionHome_meshDiscovery,
                      onTap: () => open(const DiscoveryScreen()),
                    ),
                  GlassActionRow(
                    icon: Icons.map_outlined,
                    iconColor: MeshPalette.hue(2),
                    title: l10n.bastion_mapCoverage,
                    onTap: () => open(const BastionMapHubScreen()),
                  ),
                  GlassActionRow(
                    icon: Icons.route_rounded,
                    iconColor: MeshPalette.hue(3),
                    title: l10n.bastion_routeIntelligence,
                    onTap: () => open(const BastionPathHubScreen()),
                  ),
                  GlassActionRow(
                    icon: Icons.cell_tower_rounded,
                    iconColor: MeshPalette.hue(4),
                    title: l10n.bastion_repeaterTools,
                    onTap: () => open(const BastionRepeaterToolsScreen()),
                  ),
                  GlassActionRow(
                    icon: Icons.analytics_outlined,
                    iconColor: MeshPalette.hue(5),
                    title: l10n.bastion_fieldStats,
                    onTap: () => open(const BastionFieldStatsScreen()),
                  ),
                  GlassActionRow(
                    icon: Icons.explore_outlined,
                    iconColor: MeshPalette.hue(6),
                    title: l10n.bastionHome_getStarted,
                    onTap: () => open(const BastionSetupScreen()),
                  ),
                  if (identical(
                    MeshPalette.current,
                    BastionTheme.holiday.palette,
                  ))
                    const HolidayBanner(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Check in, first choosing recipients and starting the trip if needed.
  Future<void> _checkIn(BuildContext context, FieldOpsService ops) async {
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    if (!hasCheckInContacts(ops)) {
      final saved = await showQuickTripSetup(context, ops, forSos: false);
      if (!saved || !hasCheckInContacts(ops)) return;
    }
    if (!ops.trip.active) {
      try {
        await ops.startTrip();
      } catch (e) {
        messenger.showSnackBar(SnackBar(content: Text('$e')));
        return;
      }
    }
    await navigator.push(
      MaterialPageRoute<void>(
        builder: (_) => const BastionFieldOpsScreen(initialCheckIn: true),
      ),
    );
  }
}

/// The line under Check in and SOS: both hints, or one when they're the
/// same (with no radio both say "Connect your radio first.").
@visibleForTesting
String joinHomeHints(String checkIn, String sos) =>
    checkIn == sos ? checkIn : '$checkIn $sos';
