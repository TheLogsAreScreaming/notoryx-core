import 'prefs_manager.dart';

/// Which conversations the user pinned to the top of Chats, per radio.
class PinnedChatsStore {
  static const _prefix = 'pinned_chats_';

  static String _key(String selfKeyHex) =>
      '$_prefix${selfKeyHex.length > 10 ? selfKeyHex.substring(0, 10) : selfKeyHex}';

  static Set<String> load(String selfKeyHex) {
    if (!PrefsManager.isInitialized) return {};
    return {...?PrefsManager.instance.getStringList(_key(selfKeyHex))};
  }

  static Future<void> save(String selfKeyHex, Set<String> ids) async {
    if (!PrefsManager.isInitialized) return;
    await PrefsManager.instance.setStringList(_key(selfKeyHex), ids.toList());
  }
}
