import 'dart:convert';

import 'package:xml/xml.dart';

/// Something a TAK app told us about: a person or unit, or a map marker.
class TakContact {
  final String uid;
  final String callsign;

  /// The Cursor on Target type, for example `a-f-G-U-C`.
  final String type;
  final double lat;
  final double lon;
  final String remarks;

  /// When the sender made the event, and when it says to stop showing it.
  final DateTime time;
  final DateTime stale;

  const TakContact({
    required this.uid,
    required this.callsign,
    required this.type,
    required this.lat,
    required this.lon,
    required this.remarks,
    required this.time,
    required this.stale,
  });

  /// A drawn point or marker rather than a person, unit or vehicle.
  bool get isMarker => !type.startsWith('a-');

  /// Marked hostile or suspect by whoever sent it.
  bool get isHostile => type.startsWith('a-h') || type.startsWith('a-s');
}

/// The largest datagram worth reading. A position event is a few hundred
/// bytes; anything far larger is not one.
const int takMaxEventBytes = 8192;

/// Reads one Cursor on Target event. Null for anything that isn't a
/// position this app can show: not XML, no usable point, a delete or chat
/// event, or one of this app's own events coming back.
TakContact? parseCotEvent(
  List<int> bytes, {
  String ownUidPrefix = 'MESHCORE-',
}) {
  if (bytes.isEmpty || bytes.length > takMaxEventBytes) return null;
  final XmlElement event;
  try {
    final text = utf8.decode(bytes, allowMalformed: true);
    final start = text.indexOf('<event');
    if (start < 0) return null;
    event = XmlDocument.parse(text.substring(start)).rootElement;
  } on XmlException {
    return null;
  } on FormatException {
    return null;
  }
  if (event.name.local != 'event') return null;
  final uid = event.getAttribute('uid')?.trim() ?? '';
  final type = event.getAttribute('type')?.trim() ?? '';
  if (uid.isEmpty || uid.length > 128 || uid.startsWith(ownUidPrefix)) {
    return null;
  }
  // Atoms (people, units) and map points only: no chat, tasking or deletes.
  if (!type.startsWith('a-') && !type.startsWith('b-m-p')) return null;
  final point = event.getElement('point');
  final lat = double.tryParse(point?.getAttribute('lat') ?? '');
  final lon = double.tryParse(point?.getAttribute('lon') ?? '');
  if (lat == null || lon == null || !lat.isFinite || !lon.isFinite) {
    return null;
  }
  if (lat.abs() > 90 || lon.abs() > 180 || (lat == 0 && lon == 0)) return null;
  final time = DateTime.tryParse(event.getAttribute('time') ?? '');
  final stale = DateTime.tryParse(event.getAttribute('stale') ?? '');
  if (time == null || stale == null) return null;
  final detail = event.getElement('detail');
  final callsign = _clean(
    detail?.getElement('contact')?.getAttribute('callsign') ?? '',
    48,
  );
  return TakContact(
    uid: uid,
    callsign: callsign.isEmpty ? _clean(uid, 24) : callsign,
    type: type,
    lat: lat,
    lon: lon,
    remarks: _clean(detail?.getElement('remarks')?.innerText ?? '', 200),
    time: time,
    stale: stale,
  );
}

String _clean(String s, int max) {
  final t = s.replaceAll(RegExp(r'[\x00-\x1f\x7f]'), ' ').trim();
  return t.length > max ? t.substring(0, max) : t;
}
