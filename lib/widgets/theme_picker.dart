import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../l10n/l10n.dart';
import '../services/app_settings_service.dart';
import '../services/backdrop_store.dart';
import '../theme/mesh_theme.dart';
import 'holiday_scene.dart';

/// The themes as cards, each with a miniature of the app in that
/// theme. A tap applies and saves the theme at once. When Seasonal is
/// chosen, its season and holiday controls appear below.
///
/// A background the person picked (Settings → Background) is drawn over
/// every theme's own, so a new theme can look unchanged. When one is on,
/// choosing a theme offers to switch back to the theme's background.
class ThemePicker extends StatelessWidget {
  const ThemePicker({super.key, this.backdropStore});

  /// Defaults to [BackdropStore.instance].
  final BackdropStore? backdropStore;

  Future<void> _choose(
    BuildContext context,
    AppSettingsService service,
    BastionTheme theme,
  ) async {
    final store = backdropStore ?? BackdropStore.instance;
    final changed = BastionTheme.fromId(service.settings.appTheme) != theme;
    final messenger = ScaffoldMessenger.maybeOf(context);
    final l10n = context.l10n;
    await service.setAppTheme(theme.id);
    if (!changed || !store.style.isCustom || messenger == null) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          key: const ValueKey('theme-backdrop-offer'),
          content: Text(l10n.theme_customBackdropNote),
          duration: const Duration(seconds: 8),
          action: SnackBarAction(
            label: l10n.theme_useThemeBackdrop,
            // Keeps the colours and photo, so the background can be
            // turned back on in Settings → Background.
            onPressed: () =>
                store.setStyle(store.style.copyWith(kind: BackdropKind.theme)),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final service = context.watch<AppSettingsService>();
    final settings = service.settings;
    final selected = BastionTheme.fromId(settings.appTheme);
    final season = activeSeason(
      override: settings.seasonalOverride,
      holidays: settings.seasonalHolidays,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 300 ? 2 : 1;
            const gap = 12.0;
            final width =
                (constraints.maxWidth - gap * (columns - 1)) / columns;
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (final t in BastionTheme.values)
                  SizedBox(
                    width: width,
                    child: _ThemeCard(
                      theme: t,
                      palette: t == BastionTheme.seasonal
                          ? season.palette
                          : t.palette,
                      selected: t == selected,
                      onTap: () => _choose(context, service, t),
                    ),
                  ),
              ],
            );
          },
        ),
        if (selected == BastionTheme.seasonal ||
            BastionTheme.fromId(settings.darkModeTheme) ==
                    BastionTheme.seasonal &&
                settings.darkModeTheme.isNotEmpty) ...[
          const SizedBox(height: 12),
          _SeasonalControls(service: service, active: season),
        ],
        const SizedBox(height: 12),
        _DarkModeControls(service: service),
      ],
    );
  }
}

/// The short description of [theme], in the app's language.
String themeDescription(AppLocalizations l10n, BastionTheme theme) =>
    switch (theme) {
      BastionTheme.blackout => l10n.theme_descBlackout,
      BastionTheme.tactical => l10n.theme_descTactical,
      BastionTheme.okabeIto => l10n.theme_descOkabeIto,
      BastionTheme.nightOps => l10n.theme_descNightOps,
      BastionTheme.seasonal => l10n.theme_descSeasonal,
      BastionTheme.holiday => l10n.theme_descHoliday,
    };

/// The name of [season], in the app's language.
String seasonName(AppLocalizations l10n, Season season) => switch (season) {
  Season.spring => l10n.season_spring,
  Season.summer => l10n.season_summer,
  Season.autumn => l10n.season_autumn,
  Season.winter => l10n.season_winter,
  Season.halloween => l10n.season_halloween,
  Season.christmas => l10n.season_christmas,
  Season.valentine => l10n.season_valentine,
};

class _ThemeCard extends StatelessWidget {
  const _ThemeCard({
    required this.theme,
    required this.palette,
    required this.selected,
    required this.onTap,
  });

  final BastionTheme theme;
  final BastionPalette palette;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = palette;
    final ring = Theme.of(context).colorScheme.primary;
    final description = themeDescription(l10n, theme);
    final radius = BorderRadius.circular(MeshRadii.lg);
    return Semantics(
      button: true,
      selected: selected,
      label: '${theme.label}. $description',
      // Excluding the children drops the InkWell's tap, so add it back or
      // screen-reader users couldn't choose a theme.
      onTap: onTap,
      excludeSemantics: true,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          key: ValueKey('theme-${theme.id}'),
          onTap: onTap,
          borderRadius: radius,
          child: AnimatedContainer(
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 180),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: p.bg,
              borderRadius: radius,
              border: Border.all(
                color: selected ? ring : p.line2,
                width: selected ? 3 : 1,
              ),
              boxShadow: selected
                  ? [
                      BoxShadow(
                        color: ring.withValues(alpha: 0.35),
                        blurRadius: 12,
                      ),
                    ]
                  : null,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _MiniApp(palette: p),
                if (theme == BastionTheme.holiday)
                  const Padding(
                    padding: EdgeInsets.only(top: 4),
                    child: Image(
                      image: AssetImage(HolidayScene.asset),
                      excludeFromSemantics: true,
                    ),
                  ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        theme.label,
                        style: TextStyle(
                          color: p.ink,
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    if (selected)
                      Icon(Icons.check_circle, size: 20, color: p.accent),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: TextStyle(color: p.ink3, fontSize: 12, height: 1.25),
                ),
                if (selected) ...[
                  const SizedBox(height: 4),
                  Text(
                    l10n.theme_selected,
                    style: TextStyle(
                      color: p.accent,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A miniature of the app: app bar, a received and a sent message, a
/// button, an SOS chip and the navigation bar, all in [palette].
class _MiniApp extends StatelessWidget {
  const _MiniApp({required this.palette});

  final BastionPalette palette;

  @override
  Widget build(BuildContext context) {
    final p = palette;
    Widget bar(double width, Color color, {double height = 5}) => Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(3),
      ),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(MeshRadii.sm),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [p.bg1, Color.lerp(p.bg1, p.secondary, 0.10)!],
          ),
          border: Border.all(color: p.line),
          borderRadius: BorderRadius.circular(MeshRadii.sm),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // App bar.
            Container(
              color: p.bg2,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: p.signal,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  bar(36, p.ink),
                  const Spacer(),
                  bar(14, p.ink3),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Received message.
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: p.bg3,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          bar(20, p.tertiary, height: 4),
                          const SizedBox(height: 3),
                          bar(44, p.ink2, height: 4),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  // Sent message.
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: p.me,
                        border: Border.all(color: p.meBorder),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: bar(38, p.meInk, height: 4),
                    ),
                  ),
                  const SizedBox(height: 7),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 16,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: p.accent,
                            borderRadius: BorderRadius.circular(MeshRadii.pill),
                          ),
                          child: bar(22, p.onAccent, height: 4),
                        ),
                      ),
                      const SizedBox(width: 5),
                      Container(
                        height: 16,
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: p.alert,
                          borderRadius: BorderRadius.circular(MeshRadii.pill),
                        ),
                        child: Text(
                          'SOS',
                          style: TextStyle(
                            color: MeshPalette.onColor(p.alert),
                            fontSize: 8,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Navigation bar.
            Container(
              color: p.bg2,
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  for (final c in [p.accent, p.ink4, p.ink4, p.ink4])
                    Container(
                      width: c == p.accent ? 16 : 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: c,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SeasonalControls extends StatelessWidget {
  const _SeasonalControls({required this.service, required this.active});

  final AppSettingsService service;
  final Season active;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final settings = service.settings;
    final auto = seasonFor(DateTime.now(), holidays: settings.seasonalHolidays);
    final value = Season.fromId(settings.seasonalOverride)?.id ?? 'auto';
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(MeshRadii.md),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(
        children: [
          ListTile(
            key: const ValueKey('seasonal-season'),
            leading: const Icon(Icons.eco_outlined),
            title: Text(l10n.seasonal_season),
            subtitle: Text(
              value == 'auto'
                  ? l10n.seasonal_autoHint
                  : seasonName(l10n, active),
            ),
          ),
          // On its own full-width row: as a ListTile trailing widget the
          // longest choice ("Automatic (… now)") could take the whole tile
          // width on a phone, which breaks the tile's layout.
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 8),
            child: DropdownButton<String>(
              key: const ValueKey('seasonal-season-choice'),
              value: value,
              isExpanded: true,
              underline: const SizedBox.shrink(),
              onChanged: (v) {
                if (v != null) service.setSeasonalOverride(v);
              },
              items: [
                DropdownMenuItem(
                  value: 'auto',
                  child: Text(
                    l10n.seasonal_auto(seasonName(l10n, auto)),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                for (final s in Season.values)
                  DropdownMenuItem(
                    value: s.id,
                    child: Text(seasonName(l10n, s)),
                  ),
              ],
            ),
          ),
          const Divider(height: 1),
          SwitchListTile(
            key: const ValueKey('seasonal-holidays'),
            secondary: const Icon(Icons.celebration_outlined),
            title: Text(l10n.seasonal_holidays),
            subtitle: Text(l10n.seasonal_holidaysHint),
            value: settings.seasonalHolidays,
            onChanged: service.setSeasonalHolidays,
          ),
        ],
      ),
    );
  }
}

/// An optional second theme for when the device is in dark mode.
class _DarkModeControls extends StatelessWidget {
  const _DarkModeControls({required this.service});

  final AppSettingsService service;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final settings = service.settings;
    final on = settings.darkModeTheme.isNotEmpty;
    final current = BastionTheme.fromId(settings.darkModeTheme);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(MeshRadii.md),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(
        children: [
          SwitchListTile(
            key: const ValueKey('dark-mode-switch'),
            secondary: const Icon(Icons.dark_mode_outlined),
            title: Text(l10n.theme_darkMode),
            subtitle: Text(l10n.theme_darkModeHint),
            value: on,
            onChanged: (value) => service.setDarkModeTheme(
              !value
                  ? ''
                  // Start with a dark theme other than the day one.
                  : settings.appTheme == BastionTheme.nightOps.id
                  ? BastionTheme.blackout.id
                  : BastionTheme.nightOps.id,
            ),
          ),
          if (on) ...[
            const Divider(height: 1),
            ListTile(
              key: const ValueKey('dark-mode-theme'),
              leading: const Icon(Icons.nights_stay_outlined),
              title: Text(l10n.theme_darkModeTheme),
              trailing: DropdownButton<String>(
                value: current.id,
                underline: const SizedBox.shrink(),
                onChanged: (v) {
                  if (v != null) service.setDarkModeTheme(v);
                },
                items: [
                  for (final t in BastionTheme.values)
                    DropdownMenuItem(value: t.id, child: Text(t.label)),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
