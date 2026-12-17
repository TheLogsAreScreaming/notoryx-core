import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/services/encrypted_backup_service.dart';
import 'package:meshcore_open/storage/contact_store.dart';
import 'package:meshcore_open/storage/db/contact_db_import.dart';
import 'package:meshcore_open/storage/db/message_db.dart';
import 'package:meshcore_open/storage/db/message_db_key.dart';
import 'package:meshcore_open/storage/db/message_db_native.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/storage/secure_prefs.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqlite3/sqlite3.dart';

const _radioA = 'aaaaaaaaaaaa';
const _radioB = 'bbbbbbbbbbbb';
const _passphrase = 'a-long-secret-passphrase';

class _Vault implements MessageDbKeyVault {
  String? key;
  @override
  Future<String?> read() async => key;
  @override
  Future<void> write(String k) async => key = k;
  @override
  Future<void> delete() async => key = null;
}

Contact _contact(int seed, {String? name}) => Contact(
  publicKey: Uint8List.fromList(List.generate(32, (i) => i + seed)),
  name: name ?? 'Node $seed',
  type: 2,
  flags: 1,
  pathLength: 1,
  path: Uint8List.fromList([0x11]),
  pathOverride: 1,
  pathOverrideBytes: Uint8List.fromList([0x22]),
  latitude: 40.5,
  longitude: -75.25,
  lastSeen: DateTime.fromMillisecondsSinceEpoch(1000),
  lastMessageAt: DateTime.fromMillisecondsSinceEpoch(2000),
  lastModified: DateTime.fromMillisecondsSinceEpoch(3000),
  isActive: false,
  wasPulled: true,
  rawPacket: Uint8List.fromList([1, 2, 3]),
);

/// A new store, as after an app restart.
ContactStore _store([String radio = _radioA]) =>
    ContactStore()..setPublicKeyHex = radio;

Future<List<String>> _names(ContactStore store) async =>
    (await store.loadContacts()).map((c) => c.name).toList()..sort();

/// Every field, so nothing is lost on the way through a store.
List<Object?> _fields(Contact c) => [
  c.publicKeyHex,
  c.name,
  c.type,
  c.flags,
  c.pathLength,
  c.path,
  c.pathOverride,
  c.pathOverrideBytes,
  c.latitude,
  c.longitude,
  c.lastSeen,
  c.lastMessageAt,
  c.lastModified,
  c.isActive,
  c.wasPulled,
  c.rawPacket,
];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const pathProvider = MethodChannel('plugins.flutter.io/path_provider');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  late Directory dir;
  late _Vault vault;
  MessageDb? messages;

  File file(String name) => File('${dir.path}/$name');

  /// Opens the message database, as a start of the app does.
  Future<void> start({required bool encrypted}) async {
    messages?.close();
    SecurePrefs.resetForTest();
    messages = await openMessageDbFile(
      file('messages.db').path,
      wantEncrypted: encrypted,
      vault: vault,
    );
    await SecurePrefs.attach(messages);
  }

  /// Writes the file those builds kept contacts in.
  void writeOldDb(Map<String, List<Contact>> contacts) {
    final db = sqlite3.open(file('contacts.db').path);
    db.execute('PRAGMA journal_mode = WAL');
    for (final MapEntry(key: scope, value: list) in contacts.entries) {
      db.execute('''
        CREATE TABLE contacts_$scope (
          pub_key_hex TEXT PRIMARY KEY, name TEXT NOT NULL,
          type INTEGER NOT NULL, flags INTEGER NOT NULL DEFAULT 0,
          path_length INTEGER NOT NULL DEFAULT 0, path BLOB,
          path_override INTEGER, path_override_bytes BLOB,
          latitude REAL, longitude REAL, last_seen INTEGER NOT NULL,
          last_message_at INTEGER NOT NULL, last_modified INTEGER,
          is_active INTEGER NOT NULL DEFAULT 1,
          was_pulled INTEGER NOT NULL DEFAULT 0, raw_packet BLOB)
      ''');
      for (final c in list) {
        db.execute(
          'INSERT INTO contacts_$scope '
          'VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)',
          [
            c.publicKeyHex,
            c.name,
            c.type,
            c.flags,
            c.pathLength,
            c.path,
            c.pathOverride,
            c.pathOverrideBytes,
            c.latitude,
            c.longitude,
            c.lastSeen.millisecondsSinceEpoch,
            c.lastMessageAt.millisecondsSinceEpoch,
            c.lastModified?.millisecondsSinceEpoch,
            c.isActive ? 1 : 0,
            c.wasPulled ? 1 : 0,
            c.rawPacket,
          ],
        );
      }
    }
    db.close();
  }

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('contact_store_test');
    vault = _Vault();
    messages = null;
    messenger.setMockMethodCallHandler(pathProvider, (_) async => dir.path);
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    SecurePrefs.resetForTest();
  });

  tearDown(() async {
    messages?.close();
    SecurePrefs.resetForTest();
    messenger.setMockMethodCallHandler(pathProvider, null);
    await dir.delete(recursive: true);
  });

  for (final encrypted in [true, false]) {
    group(encrypted ? 'encrypted' : 'not encrypted', () {
      setUp(() => start(encrypted: encrypted));

      test('contacts load after a restart, whole', () async {
        await _store().saveContacts([_contact(1)]);
        await start(encrypted: encrypted);

        final loaded = (await _store().loadContacts()).single;
        expect(_fields(loaded), _fields(_contact(1)));
      });

      test('a removed contact does not come back', () async {
        await _store().saveContacts([_contact(1), _contact(2)]);
        await _store().saveContacts([_contact(2)]);

        expect(await _names(_store()), ['Node 2']);
      });

      test('each radio keeps its own contacts', () async {
        final store = _store();
        await store.saveContacts([_contact(1)]);
        store.setPublicKeyHex = _radioB;
        expect(await _names(store), isEmpty);
        await store.saveContacts([_contact(2)]);

        expect(await _names(_store()), ['Node 1']);
        expect(await _names(_store(_radioB)), ['Node 2']);
      });

      // The connector replaces its list with the loaded one. If the load let
      // a radio frame in first, contacts that frame added would be lost.
      test('a load finishes before the next event is handled', () async {
        await _store().saveContacts([_contact(1)]);

        final order = <String>[];
        final frame = Completer<void>();
        Timer.run(() {
          order.add('frame');
          frame.complete();
        });
        final load = _names(_store()).then((n) => order.add('load $n'));
        await Future.wait([load, frame.future]);

        expect(order, ['load [Node 1]', 'frame']);
      });

      test('a backup holds contacts and restores them', () async {
        final service = EncryptedBackupService();
        await _store().saveContacts([_contact(1)]);
        final sealed = await service.seal(
          service.snapshot(includeChats: false),
          _passphrase,
        );

        await _store().saveContacts([]);
        await service.restore(await service.open(sealed, _passphrase));

        expect(await _names(_store()), ['Node 1']);
      });

      test('contacts move in from the old file, which is deleted', () async {
        writeOldDb({
          'aaaaaaaaaa': [_contact(1), _contact(2)],
          'bbbbbbbbbb': [_contact(3)],
          'cccccccccc': [],
        });
        await importContactDb();

        final first = (await _store().loadContacts()).first;
        expect(_fields(first), _fields(_contact(1)));
        expect(await _names(_store()), ['Node 1', 'Node 2']);
        expect(await _names(_store(_radioB)), ['Node 3']);
        expect(
          dir.listSync().where((f) => f.path.contains('contacts.db')),
          isEmpty,
        );
      });
    });
  }

  test('with encryption on, no file holds a contact in plain text', () async {
    await start(encrypted: true);
    writeOldDb({
      'aaaaaaaaaa': [_contact(1, name: 'plainneedle')],
    });
    final needle = latin1.encode('plainneedle');
    bool found(File f) =>
        latin1.decode(f.readAsBytesSync()).contains(latin1.decode(needle));
    expect(found(file('contacts.db')), isTrue);

    await importContactDb();
    await _store().saveContacts(await _store().loadContacts());

    expect(await _names(_store()), ['plainneedle']);
    expect(dir.listSync().whereType<File>().where(found), isEmpty);
    final prefs = PrefsManager.instance;
    expect(prefs.getKeys().where((k) => k.startsWith('contacts')), isEmpty);
  });

  test('a saved contact wins over the same one in the old file', () async {
    await start(encrypted: true);
    await _store().saveContacts([_contact(1, name: 'Renamed')]);
    writeOldDb({
      'aaaaaaaaaa': [_contact(1), _contact(2)],
    });
    await importContactDb();

    expect(await _names(_store()), ['Node 2', 'Renamed']);
  });

  test('a table that can\'t be read stays for the next start', () async {
    await start(encrypted: true);
    writeOldDb({
      'aaaaaaaaaa': [_contact(1)],
    });
    final db = sqlite3.open(file('contacts.db').path);
    db.execute('CREATE TABLE contacts_bbbbbbbbbb (pub_key_hex TEXT)');
    db.execute("INSERT INTO contacts_bbbbbbbbbb VALUES ('00')");
    db.close();
    await importContactDb();

    expect(await _names(_store()), ['Node 1']);
    expect(file('contacts.db').existsSync(), isTrue);

    // Removed since, so the next start must not bring it back.
    await _store().saveContacts([]);
    await importContactDb();
    expect(await _names(_store()), isEmpty);
  });

  test('without an old file nothing happens', () async {
    await importContactDb();
    expect(dir.listSync(), isEmpty);
  });
}
