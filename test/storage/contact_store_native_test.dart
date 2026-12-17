import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/storage/contact_store_native.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _radioA = 'aaaaaaaaaaaa';
const _radioB = 'bbbbbbbbbbbb';

Contact _contact(int seed) => Contact(
  publicKey: Uint8List.fromList(List.generate(32, (i) => i + seed)),
  name: 'Node $seed',
  type: 1,
  pathLength: -1,
  path: Uint8List(0),
  lastSeen: DateTime.fromMillisecondsSinceEpoch(1000),
);

/// A new store, as after an app restart.
ContactStore _store([String radio = _radioA]) =>
    ContactStore()..setPublicKeyHex = radio;

Future<List<String>> _names(ContactStore store) async =>
    (await store.loadContacts()).map((c) => c.name).toList()..sort();

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const pathProvider = MethodChannel('plugins.flutter.io/path_provider');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  late Directory dir;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('contact_store_test');
    messenger.setMockMethodCallHandler(pathProvider, (_) async => dir.path);
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    await ContactStore.initialize();
  });

  tearDown(() async {
    messenger.setMockMethodCallHandler(pathProvider, null);
    await dir.delete(recursive: true);
  });

  test('saved contacts load after a restart', () async {
    await _store().saveContacts([_contact(1), _contact(2)]);

    expect(await _names(_store()), ['Node 1', 'Node 2']);
  });

  test('a removed contact does not come back', () async {
    final store = _store();
    await store.saveContacts([_contact(1), _contact(2)]);
    await store.saveContacts([_contact(2)]);

    expect(await _names(store), ['Node 2']);
    expect(await _names(_store()), ['Node 2']);
  });

  test('switching radios keeps each radio\'s contacts apart', () async {
    final store = _store();
    await store.saveContacts([_contact(1)]);
    store.setPublicKeyHex = _radioB;
    expect(await _names(store), isEmpty);
    await store.saveContacts([_contact(2)]);

    expect(await _names(_store()), ['Node 1']);
    expect(await _names(_store(_radioB)), ['Node 2']);
  });

  // The connector replaces its list with the loaded one. If the load let a
  // radio frame in first, contacts that frame added would be lost.
  test('a load finishes before the next event is handled', () async {
    await _store().saveContacts([_contact(1)]);

    final order = <String>[];
    final frame = Completer<void>();
    Timer.run(() {
      order.add('frame');
      frame.complete();
    });
    final load = _names(_store()).then((names) => order.add('load $names'));
    await Future.wait([load, frame.future]);

    expect(order, ['load [Node 1]', 'frame']);
  });
}
