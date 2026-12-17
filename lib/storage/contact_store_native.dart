import '../models/contact.dart';
import '../utils/app_logger.dart';
import 'contact_database.dart';

class ContactStore {
  String publicKeyHex = '';
  set setPublicKeyHex(String value) =>
      publicKeyHex = value.length > 10 ? value.substring(0, 10) : '';

  String get keyFor => 'contacts$publicKeyHex';

  ContactDatabase? _db;
  String _dbKey = '';

  /// Call once at startup, before any radio connects.
  static Future<void> initialize() => ContactDatabase.prepare();

  /// The connected radio's table; a different radio gets its own.
  ContactDatabase _getDb() {
    final open = _db;
    if (open != null && _dbKey == publicKeyHex) return open;
    open?.close();
    _db = null;
    final db = ContactDatabase.open(publicKeyHex)
      ..migrateFromPrefsIfNeeded(publicKeyHex);
    _dbKey = publicKeyHex;
    return _db = db;
  }

  /// Has no await on purpose: the connector replaces its list with this one,
  /// which would drop contacts a radio sync added while it waited.
  Future<List<Contact>> loadContacts() async {
    if (publicKeyHex.isEmpty) {
      appLogger.warn('Public key hex is not set. Cannot load contacts.');
      return [];
    }
    try {
      return _getDb().loadContacts();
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
      _getDb().replaceContacts(contacts);
    } catch (e) {
      appLogger.error('Failed to save contacts to db: $e', tag: 'ContactStore');
    }
  }
}
