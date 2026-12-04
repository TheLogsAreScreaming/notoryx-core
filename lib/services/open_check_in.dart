import 'dart:convert';
import 'dart:typed_data';

import '../models/channel_message.dart';

/// Open check-in datagrams.
///
/// Some apps send a family check-in ("I'm safe", "Need help", an optional
/// location) as one GRP_DATA packet of type [dataTypeOpenCheckIn] on a
/// private channel, to a published byte layout. This app reads them and
/// shows each one as a post in that channel. It does not send them.
///
/// The same check-in may also arrive as an ordinary channel text ending in
/// `[fs:<id>]` (its "text twin"), in either order. The two are one check-in
/// and are shown once: see [findCheckInTwin].
///
/// The sender's name and key prefix are claims, not proof. Anyone who holds
/// the channel key can send any name, the same as with channel texts, so a
/// check-in is never marked as signed.

/// GRP_DATA type for an open check-in. It is in the range radios reserve for
/// formats still in development, so expect it to change once a permanent
/// number is allocated.
const int dataTypeOpenCheckIn = 0xFF46;

const int _version = 1;
const int _kindCheckIn = 1;
const int _flagHasLocation = 0x01;
const int _headerBytes = 16;
const int _maxNameBytes = 24;
const int _maxNoteBytes = 80;

/// How far apart a datagram and a text with the same id may be and still be
/// one check-in. Ids are 16 bits, so an unbounded match would pair strangers.
const Duration checkInTwinWindow = Duration(hours: 1);

/// Check-in statuses, with the words the radio sends for each. Never
/// translated: the text twin uses exactly these, and they must match.
enum OpenCheckInStatus {
  safe(1, "I'm safe"),
  help(2, 'Need help'),
  moving(3, 'On my way'),
  arrived(4, 'At the meeting point');

  const OpenCheckInStatus(this.code, this.label);

  final int code;
  final String label;

  static OpenCheckInStatus? fromCode(int code) {
    for (final s in values) {
      if (s.code == code) return s;
    }
    return null;
  }
}

/// One decoded check-in.
///
/// Layout, all integers little-endian:
/// `[version][kind][status][flags][id u16][sent at u32][sender key prefix 6]`
/// then, only when flags bit 0 is set, `[latitude i32][longitude i32]` in
/// degrees × 1,000,000, then `[name length][name]` and the note to the end.
class OpenCheckIn {
  /// Random, never 0. Pairs the datagram with its text twin.
  final int id;
  final OpenCheckInStatus status;

  /// The sender's clock, Unix seconds.
  final int sentAt;

  /// First 6 bytes of the sender's public key, as claimed by the sender.
  final Uint8List senderPrefix;
  final String name;
  final String note;
  final double? latitude;
  final double? longitude;

  const OpenCheckIn({
    required this.id,
    required this.status,
    required this.sentAt,
    required this.senderPrefix,
    required this.name,
    required this.note,
    this.latitude,
    this.longitude,
  });

  bool get hasLocation => latitude != null && longitude != null;

  String get senderPrefixHex =>
      senderPrefix.map((b) => b.toRadixString(16).padLeft(2, '0')).join();

  /// The name to show: the sender's, or their key prefix when they sent none.
  String get displayName {
    final cleaned = name.replaceAll(RegExp(r'[\x00-\x1f\x7f]'), ' ').trim();
    return cleaned.isEmpty ? senderPrefixHex : cleaned;
  }

  /// Null for anything that isn't a well-formed version 1 check-in: another
  /// version or kind, an unknown status, a short packet, a position off the
  /// globe, or another format sharing the development number.
  static OpenCheckIn? decode(Uint8List bytes) {
    if (bytes.length < _headerBytes + 1) return null;
    if (bytes[0] != _version || bytes[1] != _kindCheckIn) return null;
    final status = OpenCheckInStatus.fromCode(bytes[2]);
    if (status == null) return null;
    final data = ByteData.sublistView(bytes);
    final id = data.getUint16(4, Endian.little);
    if (id == 0) return null;

    var i = _headerBytes;
    double? latitude;
    double? longitude;
    if (bytes[3] & _flagHasLocation != 0) {
      if (bytes.length < i + 9) return null;
      latitude = data.getInt32(i, Endian.little) / 1e6;
      longitude = data.getInt32(i + 4, Endian.little) / 1e6;
      if (latitude.abs() > 90 || longitude.abs() > 180) return null;
      i += 8;
    }
    final nameLength = bytes[i++];
    if (nameLength > _maxNameBytes || i + nameLength > bytes.length) {
      return null;
    }
    final noteStart = i + nameLength;
    final noteEnd = noteStart + _maxNoteBytes < bytes.length
        ? noteStart + _maxNoteBytes
        : bytes.length;
    return OpenCheckIn(
      id: id,
      status: status,
      sentAt: data.getUint32(6, Endian.little),
      senderPrefix: Uint8List.fromList(bytes.sublist(10, 16)),
      name: utf8.decode(bytes.sublist(i, noteStart), allowMalformed: true),
      note: utf8.decode(
        bytes.sublist(noteStart, noteEnd),
        allowMalformed: true,
      ),
      latitude: latitude,
      longitude: longitude,
    );
  }

  /// The check-in as channel text: the exact words of its text twin, with
  /// the position added when there is one (the twin never carries it).
  String get text {
    final cleanNote = note.replaceAll(RegExp(r'[\x00-\x1f\x7f]'), ' ').trim();
    final body =
        'CHECK-IN: ${status.label}.${cleanNote.isEmpty ? '' : ' $cleanNote'}';
    final tag = '[fs:${id.toRadixString(16).padLeft(4, '0')}]';
    return hasLocation ? '$body | $_position $tag' : '$body $tag';
  }

  String get _position =>
      '${latitude!.toStringAsFixed(6)},${longitude!.toStringAsFixed(6)}';

  /// When the sender says they sent it. A clock that is unset or far ahead
  /// would bury or pin the post, so anything more than a day from [now]
  /// counts as [now].
  DateTime timestamp(DateTime now) {
    final sent = DateTime.fromMillisecondsSinceEpoch(sentAt * 1000);
    return sent.difference(now).abs() > const Duration(days: 1) ? now : sent;
  }
}

final RegExp _twinTag = RegExp(r'\[fs:([0-9a-f]{4})\]\s*$');

/// The check-in id in [text]'s closing `[fs:<id>]` tag, or null when it has
/// none. Both a text twin and a shown datagram end with the tag.
int? checkInTwinId(String text) {
  if (!text.startsWith('CHECK-IN: ')) return null;
  final match = _twinTag.firstMatch(text);
  if (match == null) return null;
  final id = int.parse(match.group(1)!, radix: 16);
  return id == 0 ? null : id;
}

/// The incoming post in [messages] that is the same check-in as [id], when
/// one arrived within [checkInTwinWindow] of [at]. Newest first.
ChannelMessage? findCheckInTwin(
  Iterable<ChannelMessage> messages,
  int id,
  DateTime at,
) {
  ChannelMessage? found;
  for (final m in messages) {
    if (m.isOutgoing) continue;
    if (m.timestamp.difference(at).abs() > checkInTwinWindow) continue;
    if (checkInTwinId(m.text) != id) continue;
    if (found == null || m.timestamp.isAfter(found.timestamp)) found = m;
  }
  return found;
}
