import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/storage/contact_store_web.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('contacts survive a save and load without SQLite', () async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    final contact = Contact(
      publicKey: Uint8List.fromList(List.generate(32, (i) => i)),
      name: 'Ridge',
      type: 2,
      pathLength: 1,
      path: Uint8List.fromList([0x11]),
      lastSeen: DateTime.fromMillisecondsSinceEpoch(1000),
      wasPulled: true,
    );
    await (ContactStore()..setPublicKeyHex = 'aabbccddeeff').saveContacts([
      contact,
    ]);

    final store = ContactStore()..setPublicKeyHex = 'aabbccddeeff';
    final loaded = (await store.loadContacts()).single;
    expect(loaded.publicKeyHex, contact.publicKeyHex);
    expect(loaded.name, 'Ridge');
    expect(loaded.path, [0x11]);
    expect(loaded.wasPulled, isTrue);
  });
}
