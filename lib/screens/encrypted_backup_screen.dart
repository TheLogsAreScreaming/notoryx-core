import 'dart:io';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../l10n/l10n.dart';
import '../services/backdrop_store.dart';
import '../services/encrypted_backup_service.dart';
import '../services/node_look_store.dart';
import '../services/save_document.dart';
import '../storage/db/history_backup.dart';
import '../storage/db/message_db.dart';
import '../widgets/ember_backdrop.dart';

class EncryptedBackupScreen extends StatefulWidget {
  const EncryptedBackupScreen({super.key});
  @override
  State<EncryptedBackupScreen> createState() => _EncryptedBackupScreenState();
}

class _EncryptedBackupScreenState extends State<EncryptedBackupScreen> {
  final _passphrase = TextEditingController();
  final _confirmation = TextEditingController();
  final _restorePassphrase = TextEditingController();
  bool _busy = false;
  bool _includeHistory = true;
  String? _status;

  @override
  void dispose() {
    _passphrase.dispose();
    _confirmation.dispose();
    _restorePassphrase.dispose();
    super.dispose();
  }

  /// Writes the encrypted backup, then either opens the system "Save as"
  /// dialog ([share] false, Android) or the share sheet.
  Future<void> _export({required bool share}) async {
    if (_passphrase.text.length < 12 ||
        _passphrase.text != _confirmation.text) {
      setState(() => _status = context.l10n.bk_mismatch);
      return;
    }
    setState(() {
      _busy = true;
      _status = null;
    });
    File? file;
    try {
      final service = EncryptedBackupService();
      var values = service.snapshot(includeChats: false);
      final db = _includeHistory ? await MessageDb.ready : null;
      if (db != null) values = EncryptedBackupService.withHistory(values, db);
      final encrypted = await service.seal(values, _passphrase.text);
      final directory = await getTemporaryDirectory();
      await clearOldBackupFiles(directory);
      file = File(
        '${directory.path}/bastion-backup-${DateTime.now().millisecondsSinceEpoch}.json',
      );
      await file.writeAsString(encrypted, flush: true);
      if (!mounted) return;
      if (!share) {
        final stamp = DateTime.now().toIso8601String().substring(0, 10);
        final saved = await SaveDocument.save(
          path: file.path,
          name: 'bastion-backup-$stamp.json',
        );
        await file.delete();
        if (!saved) {
          if (mounted) setState(() => _status = context.l10n.bk_cancelled);
          return;
        }
        _passphrase.clear();
        _confirmation.clear();
        if (mounted) setState(() => _status = context.l10n.bk_saved);
        return;
      }
      final box = context.findRenderObject() as RenderBox?;
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          sharePositionOrigin: box == null
              ? null
              : box.localToGlobal(Offset.zero) & box.size,
        ),
      );
      _passphrase.clear();
      _confirmation.clear();
      if (mounted) {
        setState(() => _status = context.l10n.bk_done);
      }
    } on BackupTooLargeException {
      if (mounted) {
        setState(() => _status = context.l10n.bk_tooLarge);
      }
    } catch (_) {
      if (mounted) {
        setState(() => _status = context.l10n.bk_failed);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _restore() async {
    final XFile? file;
    try {
      file = await openFile();
    } catch (_) {
      setState(() => _status = context.l10n.bk_cantOpen);
      return;
    }
    if (file == null || !mounted) return;
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final service = EncryptedBackupService();
      final Map<String, Object> values;
      try {
        values = await service.open(
          await file.readAsString(),
          _restorePassphrase.text,
        );
      } catch (_) {
        if (mounted) {
          setState(() => _status = context.l10n.bk_wrongPass);
        }
        return;
      }
      if (!mounted) return;
      final count = values.keys
          .where(EncryptedBackupService.isRestorable)
          .length;
      final messages = HistoryBackup.count(values[HistoryBackup.key]);
      final go = await showDialog<bool>(
        context: context,
        builder: (dialog) => AlertDialog(
          title: Text(context.l10n.bk_confirmTitle),
          content: Text(
            messages > 0
                ? '${context.l10n.bk_confirmBody(count)}\n\n'
                      '${context.l10n.bk_confirmHistory(messages)}'
                : context.l10n.bk_confirmBody(count),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialog, false),
              child: Text(context.l10n.common_cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialog, true),
              child: Text(context.l10n.bk_restore),
            ),
          ],
        ),
      );
      if (go != true) return;
      final restored = await service.restore(values);
      BackdropStore.instance.reload();
      NodeLookStore.instance.reload();
      final db = messages > 0 ? await MessageDb.ready : null;
      final added = db == null
          ? 0
          : EncryptedBackupService.restoreHistory(values, db);
      _restorePassphrase.clear();
      if (mounted) {
        final l10n = context.l10n;
        setState(
          () => _status = added > 0
              ? '${l10n.bk_restoredHistory(added)} ${l10n.bk_restored(restored)}'
              : l10n.bk_restored(restored),
        );
      }
    } on RestoreRolledBackException {
      if (mounted) {
        setState(() => _status = context.l10n.bk_rolledBack);
      }
    } catch (_) {
      if (mounted) {
        setState(() => _status = context.l10n.bk_partial);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => EmberBackdrop(
    scene: EmberScene.more,
    child: Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        title: Text(context.l10n.bk_title),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(context.l10n.bk_intro),
          const SizedBox(height: 16),
          Text(context.l10n.bk_keep),
          const SizedBox(height: 16),
          TextField(
            controller: _passphrase,
            obscureText: true,
            enabled: !_busy,
            autocorrect: false,
            enableSuggestions: false,
            decoration: InputDecoration(labelText: context.l10n.bk_pass),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _confirmation,
            obscureText: true,
            enabled: !_busy,
            autocorrect: false,
            enableSuggestions: false,
            decoration: InputDecoration(labelText: context.l10n.bk_confirm),
          ),
          SwitchListTile(
            key: const ValueKey('backup-history'),
            contentPadding: EdgeInsets.zero,
            value: _includeHistory,
            onChanged: _busy
                ? null
                : (value) => setState(() => _includeHistory = value),
            title: Text(context.l10n.bk_history),
            subtitle: Text(context.l10n.bk_historyHint),
          ),
          FilledButton(
            key: const ValueKey('backup-save'),
            onPressed: _busy
                ? null
                : () => _export(share: !SaveDocument.supported),
            child: Text(_busy ? context.l10n.bk_working : context.l10n.bk_save),
          ),
          if (SaveDocument.supported)
            OutlinedButton(
              key: const ValueKey('backup-share'),
              onPressed: _busy ? null : () => _export(share: true),
              child: Text(context.l10n.bk_share),
            ),
          const Divider(height: 40),
          Text(
            context.l10n.bk_restoreTitle,
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          // The floating label rises above the field, so leave room for it
          // under the heading.
          const SizedBox(height: 16),
          TextField(
            key: const ValueKey('restore-passphrase'),
            controller: _restorePassphrase,
            obscureText: true,
            enabled: !_busy,
            autocorrect: false,
            enableSuggestions: false,
            decoration: InputDecoration(labelText: context.l10n.bk_restorePass),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            key: const ValueKey('restore-backup'),
            onPressed: _busy ? null : _restore,
            child: Text(context.l10n.bk_choose),
          ),
          if (_status != null)
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Text(_status!),
            ),
        ],
      ),
    ),
  );
}
