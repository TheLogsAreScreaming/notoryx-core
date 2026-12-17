import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../models/contact.dart';
import '../../utils/app_logger.dart';
import '../contact_store.dart';

const _tag = 'ContactDbImport';
final _tableName = RegExp(r'^contacts_([0-9a-fA-F]{1,10})$');

Future<void> importContactDb() async {
  try {
    final dir = await getApplicationSupportDirectory();
    final path = p.join(dir.path, 'contacts.db');
    if (!await File(path).exists()) return;
    if (!await _importTables(path)) return;
    for (final suffix in ['-wal', '-shm', '-journal', '']) {
      final file = File('$path$suffix');
      if (await file.exists()) await file.delete();
    }
  } catch (e) {
    appLogger.error(
      'Could not move contacts out of the old file: $e',
      tag: _tag,
    );
  }
}

/// Returns whether every table was moved. One that fails is left in place and
/// tried again at the next start.
Future<bool> _importTables(String path) async {
  final db = sqlite3.open(path);
  var complete = true;
  try {
    // Overwrite dropped rows, in case the file can't be deleted.
    db.execute('PRAGMA secure_delete = ON');
    final tables = [
      for (final row in db.select(
        "SELECT name FROM sqlite_master WHERE type = 'table'",
      ))
        row['name'] as String,
    ];
    for (final table in tables) {
      final scope = _tableName.firstMatch(table)?.group(1);
      if (scope == null) continue;
      try {
        await _importTable(db, table, scope);
        // Dropped so a later start can't bring back contacts removed since.
        db.execute('DROP TABLE $table');
      } catch (e) {
        complete = false;
        appLogger.error('Could not move $table: $e', tag: _tag);
      }
    }
  } finally {
    db.close();
  }
  return complete;
}

Future<void> _importTable(Database db, String table, String scope) async {
  final rows = db.select('SELECT * FROM $table').map(_fromRow).toList();
  if (rows.isEmpty) return;
  final store = ContactStore()..publicKeyHex = scope;
  // Anything already in the store is newer than the file.
  final merged = {
    for (final c in rows) c.publicKeyHex: c,
    for (final c in await store.loadContacts()) c.publicKeyHex: c,
  };
  await store.saveContacts(merged.values.toList());
  final saved = {for (final c in await store.loadContacts()) c.publicKeyHex};
  if (!saved.containsAll(merged.keys)) {
    throw StateError('contacts did not store correctly');
  }
  appLogger.info('Moved ${rows.length} contacts ($scope)', tag: _tag);
}

Contact _fromRow(Row row) => Contact(
  publicKey: _hexToBytes(row['pub_key_hex'] as String),
  name: row['name'] as String,
  type: row['type'] as int,
  flags: row['flags'] as int,
  pathLength: row['path_length'] as int,
  path: row['path'] as Uint8List? ?? Uint8List(0),
  pathOverride: row['path_override'] as int?,
  pathOverrideBytes: row['path_override_bytes'] as Uint8List?,
  latitude: row['latitude'] as double?,
  longitude: row['longitude'] as double?,
  lastSeen: DateTime.fromMillisecondsSinceEpoch(row['last_seen'] as int),
  lastMessageAt: DateTime.fromMillisecondsSinceEpoch(
    row['last_message_at'] as int,
  ),
  lastModified: switch (row['last_modified']) {
    final int ms => DateTime.fromMillisecondsSinceEpoch(ms),
    _ => null,
  },
  isActive: row['is_active'] != 0,
  wasPulled: row['was_pulled'] != 0,
  rawPacket: row['raw_packet'] as Uint8List?,
);

Uint8List _hexToBytes(String hex) => Uint8List.fromList([
  for (var i = 0; i < hex.length; i += 2)
    int.parse(hex.substring(i, i + 2), radix: 16),
]);
