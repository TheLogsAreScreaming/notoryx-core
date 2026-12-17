/// Contacts are kept in SQLite where it's available, and in preferences on
/// web.
library;

export 'contact_store_web.dart'
    if (dart.library.ffi) 'contact_store_native.dart';
