import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart';

import '../models/contact.dart';
import '../utils/app_logger.dart';
import 'secure_prefs.dart';

class ContactDatabase {
  ContactDatabase._(this._db, this._table);

  final Database _db;
  final String _table;

  static String? _directory;

  /// Finds where the database lives. Call once at startup: doing it here lets
  /// [open] run without waiting, so a load can't overlap a radio sync.
  static Future<void> prepare() async {
    try {
      final dir = await getApplicationSupportDirectory();
      await dir.create(recursive: true);
      _directory = dir.path;
    } catch (e) {
      _directory = null;
      appLogger.error(
        'Contacts will not be saved, no folder for them: $e',
        tag: 'ContactDatabase',
      );
    }
  }

  /// Opens the table for one radio, in memory if [prepare] found no folder.
  static ContactDatabase open(String pubKeyHex) {
    final scope = pubKeyHex.length > 10
        ? pubKeyHex.substring(0, 10)
        : pubKeyHex;
    final table = 'contacts_$scope';
    final dir = _directory;
    final Database db;
    if (dir == null) {
      db = sqlite3.openInMemory();
    } else {
      db = sqlite3.open(p.join(dir, 'contacts.db'));
      db.execute('PRAGMA journal_mode = WAL');
      db.execute('PRAGMA synchronous = NORMAL');
    }
    _ensureTable(db, table);
    return ContactDatabase._(db, table);
  }

  static void _ensureTable(Database db, String table) {
    db.execute('''
      CREATE TABLE IF NOT EXISTS $table (
        pub_key_hex TEXT PRIMARY KEY,
        name        TEXT NOT NULL,
        type        INTEGER NOT NULL,
        flags       INTEGER NOT NULL DEFAULT 0,
        path_length INTEGER NOT NULL DEFAULT 0,
        path        BLOB,
        path_override INTEGER,
        path_override_bytes BLOB,
        latitude    REAL,
        longitude   REAL,
        last_seen   INTEGER NOT NULL,
        last_message_at INTEGER NOT NULL,
        last_modified INTEGER,
        is_active   INTEGER NOT NULL DEFAULT 1,
        was_pulled  INTEGER NOT NULL DEFAULT 0,
        raw_packet  BLOB
      )
    ''');
  }

  /// Makes [contacts] the whole saved list, dropping any others.
  void replaceContacts(List<Contact> contacts) {
    _db.execute('BEGIN IMMEDIATE');
    try {
      _db.execute('DELETE FROM $_table');
      _insert(contacts, 'REPLACE');
      _db.execute('COMMIT');
    } catch (_) {
      _db.execute('ROLLBACK');
      rethrow;
    }
  }

  void _insert(List<Contact> contacts, String onConflict) {
    final stmt = _db.prepare(
      'INSERT OR $onConflict INTO $_table '
      '(pub_key_hex, name, type, flags, path_length, path, '
      'path_override, path_override_bytes, latitude, longitude, '
      'last_seen, last_message_at, last_modified, is_active, '
      'was_pulled, raw_packet) '
      'VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)',
    );
    try {
      for (final c in contacts) {
        stmt.execute(_toRow(c).values.toList());
      }
    } finally {
      stmt.close();
    }
  }

  List<Contact> loadContacts() =>
      _db.select('SELECT * FROM $_table').map(_fromRow).toList();

  /// Copies contacts from the SecurePrefs JSON blob the old ContactStore wrote,
  /// then removes the blob so the migration only runs once.
  void migrateFromPrefsIfNeeded(String pubKeyHex) {
    final scope = pubKeyHex.length > 10
        ? pubKeyHex.substring(0, 10)
        : pubKeyHex;
    final prefsKey = 'contacts$scope';
    final jsonString = SecurePrefs.getString(prefsKey);
    if (jsonString == null || jsonString.isEmpty) return;
    try {
      final jsonList = jsonDecode(jsonString) as List<dynamic>;
      final contacts = jsonList
          .map((e) => _contactFromLegacyJson(e as Map<String, dynamic>))
          .whereType<Contact>()
          .toList();
      _db.execute('BEGIN');
      try {
        _insert(contacts, 'IGNORE');
        _db.execute('COMMIT');
      } catch (e) {
        _db.execute('ROLLBACK');
        rethrow;
      }
      unawaited(SecurePrefs.remove(prefsKey));
      appLogger.info(
        'Migrated ${contacts.length} contacts from prefs to sqlite ($scope)',
        tag: 'ContactDatabase',
      );
    } catch (e) {
      appLogger.error(
        'Contact prefs migration failed: $e',
        tag: 'ContactDatabase',
      );
    }
  }

  void close() => _db.close();

  Map<String, Object?> _toRow(Contact c) => {
    'pub_key_hex': c.publicKeyHex,
    'name': c.name,
    'type': c.type,
    'flags': c.flags,
    'path_length': c.pathLength,
    'path': c.path.isNotEmpty ? Uint8List.fromList(c.path) : null,
    'path_override': c.pathOverride,
    'path_override_bytes': c.pathOverrideBytes,
    'latitude': c.latitude,
    'longitude': c.longitude,
    'last_seen': c.lastSeen.millisecondsSinceEpoch,
    'last_message_at': c.lastMessageAt.millisecondsSinceEpoch,
    'last_modified': c.lastModified?.millisecondsSinceEpoch,
    'is_active': c.isActive ? 1 : 0,
    'was_pulled': c.wasPulled ? 1 : 0,
    'raw_packet': c.rawPacket,
  };

  Contact _fromRow(Row row) {
    final pathBlob = row['path'];
    final pathOverrideBlob = row['path_override_bytes'];
    final rawPacketBlob = row['raw_packet'];
    return Contact(
      publicKey: _hexToBytes(row['pub_key_hex'] as String),
      name: row['name'] as String,
      type: row['type'] as int,
      flags: row['flags'] as int? ?? 0,
      pathLength: row['path_length'] as int? ?? 0,
      path: pathBlob is Uint8List
          ? pathBlob
          : pathBlob is List
          ? Uint8List.fromList(pathBlob.cast<int>())
          : Uint8List(0),
      pathOverride: row['path_override'] as int?,
      pathOverrideBytes: pathOverrideBlob is Uint8List
          ? pathOverrideBlob
          : pathOverrideBlob is List
          ? Uint8List.fromList(pathOverrideBlob.cast<int>())
          : null,
      latitude: (row['latitude'] as num?)?.toDouble(),
      longitude: (row['longitude'] as num?)?.toDouble(),
      lastSeen: DateTime.fromMillisecondsSinceEpoch(row['last_seen'] as int),
      lastMessageAt: DateTime.fromMillisecondsSinceEpoch(
        row['last_message_at'] as int,
      ),
      lastModified: row['last_modified'] != null
          ? DateTime.fromMillisecondsSinceEpoch(row['last_modified'] as int)
          : null,
      isActive: (row['is_active'] as int? ?? 1) != 0,
      wasPulled: (row['was_pulled'] as int? ?? 0) != 0,
      rawPacket: rawPacketBlob is Uint8List
          ? rawPacketBlob
          : rawPacketBlob is List
          ? Uint8List.fromList(rawPacketBlob.cast<int>())
          : null,
    );
  }

  Contact? _contactFromLegacyJson(Map<String, dynamic> json) {
    try {
      final lastSeenMs = json['lastSeen'] as int? ?? 0;
      final lastMessageMs = json['lastMessageAt'] as int?;
      final lastModifiedMs = json['lastModified'] as int?;
      final rawPathLength = json['pathLength'] as int? ?? -1;
      final rawPath = json['path'] != null
          ? Uint8List.fromList(base64Decode(json['path'] as String))
          : Uint8List(0);
      int decodedPathLength = rawPathLength;
      Uint8List decodedPath = rawPath;
      if (rawPathLength == 0xFF || rawPathLength < 0) {
        decodedPathLength = -1;
        decodedPath = Uint8List(0);
      } else if (rawPathLength >= 64) {
        final mode = (rawPathLength & 0xC0) >> 6;
        final hopCount = rawPathLength & 0x3F;
        final width = mode + 1;
        final byteLen = hopCount * width;
        decodedPathLength = hopCount;
        if (byteLen <= rawPath.length) {
          decodedPath = rawPath.sublist(0, byteLen);
        } else {
          decodedPath = Uint8List(0);
        }
      } else if (rawPathLength == 0) {
        decodedPath = Uint8List(0);
      }
      return Contact(
        publicKey: Uint8List.fromList(
          base64Decode(json['publicKey'] as String),
        ),
        name: json['name'] as String? ?? 'Unknown',
        type: json['type'] as int? ?? 0,
        flags: json['flags'] as int? ?? 0,
        pathLength: decodedPathLength,
        path: decodedPath,
        pathOverride: json['pathOverride'] as int?,
        pathOverrideBytes: json['pathOverrideBytes'] != null
            ? Uint8List.fromList(
                base64Decode(json['pathOverrideBytes'] as String),
              )
            : null,
        latitude: (json['latitude'] as num?)?.toDouble(),
        longitude: (json['longitude'] as num?)?.toDouble(),
        lastSeen: DateTime.fromMillisecondsSinceEpoch(lastSeenMs),
        lastModified: lastModifiedMs == null
            ? null
            : DateTime.fromMillisecondsSinceEpoch(lastModifiedMs),
        lastMessageAt: DateTime.fromMillisecondsSinceEpoch(
          lastMessageMs ?? lastSeenMs,
        ),
        isActive: json['isActive'] as bool? ?? true,
        wasPulled: json['wasPulled'] as bool? ?? false,
        rawPacket: json['rawPacket'] != null
            ? Uint8List.fromList(base64Decode(json['rawPacket'] as String))
            : null,
      );
    } catch (e) {
      return null;
    }
  }

  static Uint8List _hexToBytes(String hex) {
    final bytes = <int>[];
    for (var i = 0; i < hex.length; i += 2) {
      bytes.add(int.parse(hex.substring(i, i + 2), radix: 16));
    }
    return Uint8List.fromList(bytes);
  }
}
