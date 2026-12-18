import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/models/contact.dart';

/// A RESP_CODE_CONTACT frame with the given raw position (degrees × 1e6).
Uint8List _frame(int latRaw, int lonRaw) {
  final name = utf8.encode('Summit hut');
  final tail = ByteData(16)
    ..setUint32(0, 1766000000, Endian.little)
    ..setInt32(4, latRaw, Endian.little)
    ..setInt32(8, lonRaw, Endian.little)
    ..setUint32(12, 1766000000, Endian.little);
  return Uint8List.fromList([
    respCodeContact,
    ...List.generate(32, (i) => (i * 7 + 3) & 0xFF | 1),
    advTypeChat,
    0,
    0xFF,
    ...List.filled(64, 0),
    ...name,
    ...List.filled(32 - name.length, 0),
    ...tail.buffer.asUint8List(),
  ]);
}

void main() {
  test('only 0,0 means the contact has no position', () {
    final none = Contact.fromFrame(_frame(0, 0))!;
    expect(none.latitude, isNull);
    expect(none.longitude, isNull);
  });

  test('a contact on the equator keeps its position', () {
    final c = Contact.fromFrame(_frame(0, 36820000))!;
    expect(c.latitude, 0);
    expect(c.longitude, 36.82);
  });

  test('a contact on the prime meridian keeps its position', () {
    final c = Contact.fromFrame(_frame(51480000, 0))!;
    expect(c.latitude, 51.48);
    expect(c.longitude, 0);
  });
}
