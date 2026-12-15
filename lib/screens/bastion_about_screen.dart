import '../theme/mesh_theme.dart';
import '../widgets/notoryx_logo.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../l10n/l10n.dart';
import '../widgets/ember_backdrop.dart';
import '../services/update_check_service.dart';
import 'package:url_launcher/url_launcher.dart';
import 'whats_new_screen.dart';

class BastionAboutScreen extends StatelessWidget {
  const BastionAboutScreen({super.key});

  static Color get _cyan => MeshPalette.accent;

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
          title: Text(l10n.bastionAbout_title),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(18, 10, 18, 28),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(color: MeshPalette.line),
                borderRadius: BorderRadius.circular(MeshRadii.xs),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const NotoryxLogo(size: 48),
                  const SizedBox(height: 12),
                  Text(
                    'NOTORYX',
                    style: TextStyle(
                      color: MeshPalette.ink,
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const SizedBox(height: 14),
                  Text(
                    l10n.bastionAbout_intro,
                    style: TextStyle(color: MeshPalette.ink2, height: 1.45),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            FutureBuilder<PackageInfo>(
              future: PackageInfo.fromPlatform(),
              builder: (context, snapshot) => _infoPanel(
                Icons.info_outline_rounded,
                l10n.bastionAbout_version,
                snapshot.hasData
                    ? '${snapshot.data!.version} (${snapshot.data!.buildNumber})'
                    : l10n.common_loading,
              ),
            ),
            const SizedBox(height: 12),
            const UpdateCheckPanel(),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              key: const ValueKey('about-whats-new'),
              style: OutlinedButton.styleFrom(
                foregroundColor: MeshPalette.ink,
                side: BorderSide(color: MeshPalette.line),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const WhatsNewScreen()),
              ),
              icon: const Icon(Icons.new_releases_outlined),
              label: Text(l10n.whatsNew_title),
            ),
            const SizedBox(height: 12),
            _infoPanel(
              Icons.code_rounded,
              l10n.bastionAbout_openSource,
              l10n.bastionAbout_openSourceBody,
            ),
            const SizedBox(height: 12),
            _infoPanel(
              Icons.groups_rounded,
              l10n.bastionAbout_community,
              l10n.bastionAbout_communityBody,
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: _cyan,
                foregroundColor: MeshPalette.onAccent,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: () => showLicensePage(
                context: context,
                applicationName: 'NOTORYX Core',
                applicationLegalese: l10n.bastionAbout_legalese,
              ),
              icon: const Icon(Icons.description_outlined),
              label: Text(
                l10n.bastionAbout_licenses,
                style: const TextStyle(fontWeight: FontWeight.w900),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoPanel(IconData icon, String title, String body) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      border: Border.all(color: MeshPalette.line),
      borderRadius: BorderRadius.circular(MeshRadii.xs),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: _cyan),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: MeshPalette.ink,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                body,
                style: TextStyle(color: MeshPalette.ink3, height: 1.4),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

/// "Check for updates": asks the public releases list only when tapped.
class UpdateCheckPanel extends StatefulWidget {
  const UpdateCheckPanel({super.key, this.service, this.installedVersion});

  /// For tests; the real one is made on first use.
  final UpdateCheckService? service;

  /// For tests; read from the platform otherwise.
  final String? installedVersion;

  @override
  State<UpdateCheckPanel> createState() => _UpdateCheckPanelState();
}

class _UpdateCheckPanelState extends State<UpdateCheckPanel> {
  bool _checking = false;
  UpdateCheckResult? _result;

  Future<void> _check() async {
    setState(() => _checking = true);
    final installed =
        widget.installedVersion ?? (await PackageInfo.fromPlatform()).version;
    final result = await (widget.service ?? UpdateCheckService()).check(
      installed,
    );
    if (!mounted) return;
    setState(() {
      _checking = false;
      _result = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final result = _result;
    final message = switch (result) {
      null => null,
      UpToDate() => l10n.update_upToDate,
      UpdateAvailable(:final version) => l10n.update_available(
        version.toString(),
      ),
      UpdateCheckFailed() => l10n.update_failed,
    };
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: MeshPalette.line),
        borderRadius: BorderRadius.circular(MeshRadii.xs),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (message != null) ...[
            Text(
              message,
              key: const ValueKey('update-check-message'),
              style: TextStyle(color: MeshPalette.ink, height: 1.4),
            ),
            const SizedBox(height: 10),
          ],
          if (result is UpdateAvailable)
            FilledButton.icon(
              key: const ValueKey('update-open-page'),
              onPressed: () => launchUrl(
                result.pageUrl,
                mode: LaunchMode.externalApplication,
              ),
              icon: const Icon(Icons.download_rounded),
              label: Text(l10n.update_open),
            )
          else
            OutlinedButton.icon(
              key: const ValueKey('update-check'),
              onPressed: _checking ? null : _check,
              icon: _checking
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.system_update_rounded),
              label: Text(_checking ? l10n.update_checking : l10n.update_check),
            ),
        ],
      ),
    );
  }
}
