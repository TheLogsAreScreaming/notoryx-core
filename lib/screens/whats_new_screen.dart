import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../l10n/l10n.dart';
import '../theme/mesh_theme.dart';
import '../widgets/ember_backdrop.dart';

const whatsNewAsset = 'assets/whats_new.json';

/// The changes in one released version.
class WhatsNewEntry {
  final String version;
  final String date;
  final List<String> added;
  final List<String> fixed;

  const WhatsNewEntry({
    required this.version,
    required this.date,
    required this.added,
    required this.fixed,
  });

  factory WhatsNewEntry.fromJson(Map<String, dynamic> json) => WhatsNewEntry(
    version: json['version'] as String,
    date: json['date'] as String,
    added: List<String>.from(json['new'] as List? ?? const []),
    fixed: List<String>.from(json['fixed'] as List? ?? const []),
  );
}

List<WhatsNewEntry> parseWhatsNew(String source) => [
  for (final entry in jsonDecode(source) as List)
    WhatsNewEntry.fromJson(entry as Map<String, dynamic>),
];

/// Release notes for recent versions, newest first.
class WhatsNewScreen extends StatefulWidget {
  /// Replaces the bundled notes and the installed version in tests.
  final AssetBundle? bundle;
  final String? installedVersion;

  const WhatsNewScreen({super.key, this.bundle, this.installedVersion});

  @override
  State<WhatsNewScreen> createState() => _WhatsNewScreenState();
}

class _WhatsNewScreenState extends State<WhatsNewScreen> {
  late final Future<List<WhatsNewEntry>> _entries =
      (widget.bundle ?? rootBundle)
          .loadString(whatsNewAsset)
          .then(parseWhatsNew);
  late final Future<String?> _installed = widget.installedVersion != null
      ? Future.value(widget.installedVersion)
      : PackageInfo.fromPlatform().then<String?>((info) => info.version);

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
          title: Text(l10n.whatsNew_title),
        ),
        body: FutureBuilder<List<WhatsNewEntry>>(
          future: _entries,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    l10n.whatsNew_unavailable,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: MeshPalette.ink2),
                  ),
                ),
              );
            }
            final entries = snapshot.data;
            if (entries == null) {
              return const Center(child: CircularProgressIndicator());
            }
            return FutureBuilder<String?>(
              future: _installed,
              builder: (context, installed) => ListView.separated(
                padding: const EdgeInsets.fromLTRB(18, 10, 18, 28),
                itemCount: entries.length + 1,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  if (index == entries.length) {
                    return Text(
                      l10n.whatsNew_englishOnly,
                      style: TextStyle(color: MeshPalette.ink3, fontSize: 12),
                    );
                  }
                  final entry = entries[index];
                  return _EntryCard(
                    entry: entry,
                    installed: entry.version == installed.data,
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

class _EntryCard extends StatelessWidget {
  final WhatsNewEntry entry;
  final bool installed;

  const _EntryCard({required this.entry, required this.installed});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      key: ValueKey('whats-new-${entry.version}'),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(
          color: installed ? MeshPalette.accent : MeshPalette.line,
        ),
        borderRadius: BorderRadius.circular(MeshRadii.xs),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                entry.version,
                style: TextStyle(
                  color: MeshPalette.ink,
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(entry.date, style: TextStyle(color: MeshPalette.ink3)),
              if (installed)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      size: 16,
                      color: MeshPalette.accent,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      l10n.whatsNew_installed,
                      style: TextStyle(
                        color: MeshPalette.accent,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
            ],
          ),
          if (entry.added.isNotEmpty) _group(l10n.whatsNew_new, entry.added),
          if (entry.fixed.isNotEmpty) _group(l10n.whatsNew_fixed, entry.fixed),
        ],
      ),
    );
  }

  Widget _group(String title, List<String> lines) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(height: 12),
      Text(
        title.toUpperCase(),
        style: TextStyle(
          color: MeshPalette.ink3,
          fontSize: 12,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.6,
        ),
      ),
      for (final line in lines)
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('•  ', style: TextStyle(color: MeshPalette.ink3)),
              Expanded(
                child: Text(
                  line,
                  style: TextStyle(color: MeshPalette.ink2, height: 1.4),
                ),
              ),
            ],
          ),
        ),
    ],
  );
}
