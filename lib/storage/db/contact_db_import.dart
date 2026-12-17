import 'contact_db_import_stub.dart'
    if (dart.library.ffi) 'contact_db_import_native.dart'
    as impl;

/// Moves contacts out of `contacts.db`, a plain file some builds kept them in,
/// into the contact store, then deletes the file. Encryption and backups
/// don't cover that file. Call once at startup, after the encrypted settings
/// are open and before a radio connects.
Future<void> importContactDb() => impl.importContactDb();
