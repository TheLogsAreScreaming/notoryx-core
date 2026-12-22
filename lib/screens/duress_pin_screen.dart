import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../services/app_lock_service.dart';
import '../services/field_ops_service.dart';
import '../widgets/pin_entry_dialog.dart';

/// Setting up the duress PIN: a second PIN that opens the app as usual and
/// quietly alerts the team.
class DuressPinScreen extends StatefulWidget {
  const DuressPinScreen({super.key});

  @override
  State<DuressPinScreen> createState() => _DuressPinScreenState();
}

class _DuressPinScreenState extends State<DuressPinScreen> {
  late final AppLockService _lock = context.read<AppLockService>();
  late DuressAction _action = _lock.duressAction;
  late final TextEditingController _message = TextEditingController(
    text: _lock.duressMessage,
  );

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  Future<void> _saveAction() => _lock.setDuressAction(_action, _message.text);

  Future<void> _editPin() async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    if (!await _lock.confirmOwner(l10n.appLock_reason)) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.appLock_unavailable)));
      return;
    }
    if (!mounted) return;
    final result = await showPinEntryDialog(
      context,
      title: _lock.hasDuressPin ? l10n.duress_change : l10n.duress_set,
      canRemove: _lock.hasDuressPin,
    );
    if (result == null) return;
    if (result.remove) {
      await _lock.clearDuressPin();
      return;
    }
    if (_action == DuressAction.message && _message.text.trim().isEmpty) {
      _message.text = l10n.duress_messageDefault;
    }
    await _saveAction();
    final change = await _lock.setDuressPin(result.pin);
    if (change != PinChange.saved) {
      messenger.showSnackBar(
        SnackBar(content: Text(pinChangeMessage(l10n, change))),
      );
    }
  }

  void _choose(DuressAction? action) {
    if (action == null) return;
    setState(() => _action = action);
    _saveAction();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lock = context.watch<AppLockService>();
    final ops = context.watch<FieldOpsService>();
    final recipients = [
      for (final c in ops.members) c.name,
      if (ops.sosChannel case final channel?) channel.name,
    ];
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.duress_title)),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(l10n.duress_intro),
          ),
          ListTile(
            key: const ValueKey('duress-set'),
            leading: const Icon(Icons.pin_outlined),
            title: Text(
              lock.hasDuressPin ? l10n.duress_change : l10n.duress_set,
            ),
            subtitle: Text(
              lock.hasDuressPin ? l10n.duress_on : l10n.duress_off,
            ),
            onTap: _editPin,
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Text(
              l10n.duress_actionTitle,
              style: theme.textTheme.titleSmall,
            ),
          ),
          RadioGroup<DuressAction>(
            groupValue: _action,
            onChanged: _choose,
            child: Column(
              children: [
                RadioListTile<DuressAction>(
                  value: DuressAction.sos,
                  title: Text(l10n.duress_actionSos),
                  subtitle: Text(l10n.duress_actionSosHint),
                ),
                RadioListTile<DuressAction>(
                  value: DuressAction.message,
                  title: Text(l10n.duress_actionMessage),
                  subtitle: Text(l10n.duress_actionMessageHint),
                ),
              ],
            ),
          ),
          if (_action == DuressAction.message)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: TextField(
                key: const ValueKey('duress-message'),
                controller: _message,
                maxLength: 120,
                onChanged: (_) => _saveAction(),
                decoration: InputDecoration(
                  labelText: l10n.duress_messageLabel,
                  hintText: l10n.duress_messageDefault,
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Text(
              recipients.isEmpty
                  ? l10n.duress_noRecipients
                  : l10n.duress_recipients(recipients.join(', ')),
              style: recipients.isEmpty
                  ? TextStyle(color: theme.colorScheme.error)
                  : null,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Text(
              '${l10n.duress_limits} ${l10n.duress_limitsSignature}',
              key: const ValueKey('duress-limits'),
              style: theme.textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}
