import '../models/contact.dart';
import '../utils/app_logger.dart';
import 'contact_database.dart';

class ContactStore {
  String publicKeyHex = '';
  set setPublicKeyHex(String value) =>
      publicKeyHex = value.length > 10 ? value.substring(0, 10) : '';

  String get keyFor => 'contacts$publicKeyHex';

  ContactDatabase? _db;

  Future<ContactDatabase> _getDb() async {
    _db ??= await ContactDatabase.open(publicKeyHex);
    await _db!.migrateFromPrefsIfNeeded(publicKeyHex);
    return _db!;
  }

  Future<List<Contact>> loadContacts() async {
    if (publicKeyHex.isEmpty) {
      appLogger.warn('Public key hex is not set. Cannot load contacts.');
      return [];
    }
    try {
      final db = await _getDb();
      return await db.loadContacts();
    } catch (e) {
      appLogger.error(
        'Failed to load contacts from db: $e',
        tag: 'ContactStore',
      );
      return [];
    }
  }

  Future<void> saveContacts(List<Contact> contacts) async {
    if (publicKeyHex.isEmpty) {
      appLogger.warn('Public key hex is not set. Cannot save contacts.');
      return;
    }
    try {
      final db = await _getDb();
      for (final c in contacts) {
        await db.saveContact(c);
      }
    } catch (e) {
      appLogger.error('Failed to save contacts to db: $e', tag: 'ContactStore');
    }
  }
}
