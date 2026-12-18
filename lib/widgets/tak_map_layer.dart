import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../services/tak_cot.dart';
import '../services/tak_feed_service.dart';

/// Contacts and markers received from a TAK app, drawn on the map. Shows
/// nothing unless receiving is turned on.
class TakMapLayer extends StatelessWidget {
  const TakMapLayer({super.key});

  @override
  Widget build(BuildContext context) {
    final TakFeedService feed;
    try {
      feed = context.watch<TakFeedService>();
    } on ProviderNotFoundException {
      return const SizedBox.shrink();
    }
    if (!feed.receiveEnabled) return const SizedBox.shrink();
    final contacts = feed.receivedContacts;
    if (contacts.isEmpty) return const SizedBox.shrink();
    return MarkerLayer(
      markers: [
        for (final c in contacts)
          Marker(
            key: ValueKey('tak-${c.uid}'),
            point: LatLng(c.lat, c.lon),
            width: 132,
            height: 60,
            child: _TakPin(contact: c),
          ),
      ],
    );
  }
}

Color _takColor(TakContact c) => c.isMarker
    ? const Color(0xFFB26A00)
    : c.isHostile
    ? const Color(0xFFB3261E)
    : const Color(0xFF1565C0);

class _TakPin extends StatelessWidget {
  const _TakPin({required this.contact});

  final TakContact contact;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final color = _takColor(contact);
    final kind = contact.isMarker
        ? l10n.tak_markerKindMarker
        : l10n.tak_markerKindContact;
    return Semantics(
      button: true,
      label: '$kind: ${contact.callsign}',
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _showTakContact(context, contact),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // A square frame, unlike the round mesh pins, so the two kinds
            // can be told apart without relying on colour.
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: Colors.white, width: 2),
                boxShadow: const [
                  BoxShadow(color: Colors.black38, blurRadius: 4),
                ],
              ),
              child: Icon(
                contact.isMarker ? Icons.place : Icons.person,
                size: 18,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 2),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.72),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                'TAK · ${contact.callsign}',
                maxLines: 1,
                overflow: TextOverflow.fade,
                softWrap: false,
                style: const TextStyle(color: Colors.white, fontSize: 11),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void _showTakContact(BuildContext context, TakContact c) {
  final l10n = context.l10n;
  final time = MaterialLocalizations.of(
    context,
  ).formatTimeOfDay(TimeOfDay.fromDateTime(c.time.toLocal()));
  showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (sheet) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(c.callsign, style: Theme.of(sheet).textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(
              '${c.isMarker ? l10n.tak_markerKindMarker : l10n.tak_markerKindContact} · ${c.type}',
            ),
            SelectableText(
              '${c.lat.toStringAsFixed(5)}, ${c.lon.toStringAsFixed(5)}',
            ),
            Text(l10n.tak_markerHeard(time)),
            if (c.remarks.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(c.remarks),
            ],
            const SizedBox(height: 12),
            Text(
              l10n.tak_markerSource,
              style: Theme.of(sheet).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    ),
  );
}
