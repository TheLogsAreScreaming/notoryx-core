import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Saves a file the app wrote in its temp folder to a place the user picks
/// in the system "Save as" dialog. Android only: its share sheet often has
/// no way to save a file.
class SaveDocument {
  SaveDocument._();

  @visibleForTesting
  static const channel = MethodChannel('notoryx/save_document');

  static bool get supported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  /// True once the file at [path] is copied to the place the user picked.
  /// False when they closed the dialog. Throws when the copy failed.
  static Future<bool> save({required String path, required String name}) async {
    final saved = await channel.invokeMethod<bool>('save', {
      'path': path,
      'name': name,
    });
    return saved ?? false;
  }
}

/// Deletes backup files left in [directory] by earlier exports. A shared
/// file has to outlive the share sheet, so it is cleared on the next export
/// instead of straight away.
Future<int> clearOldBackupFiles(Directory directory) async {
  var removed = 0;
  if (!await directory.exists()) return removed;
  await for (final entry in directory.list()) {
    if (entry is! File) continue;
    final name = entry.uri.pathSegments.last;
    if (!name.startsWith('bastion-backup-') || !name.endsWith('.json')) {
      continue;
    }
    try {
      await entry.delete();
      removed++;
    } catch (_) {}
  }
  return removed;
}
