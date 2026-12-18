import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/app_localizations.dart';
import '../l10n/l10n.dart';
import '../services/app_lock_service.dart';

/// What the PIN dialog was closed with: a new PIN, or a request to remove
/// the current one.
typedef PinEntry = ({String pin, bool remove});

/// Why a PIN wasn't saved, in the user's language.
String pinChangeMessage(AppLocalizations l10n, PinChange change) =>
    switch (change) {
      PinChange.saved => '',
      PinChange.invalid => l10n.appLock_pinRule,
      PinChange.sameAsOther => l10n.appLock_pinSameAsOther,
      PinChange.needsPin => l10n.duress_needsPin,
    };

/// Asks for a new PIN twice. Null when cancelled.
Future<PinEntry?> showPinEntryDialog(
  BuildContext context, {
  required String title,
  bool canRemove = false,
}) => showDialog<PinEntry>(
  context: context,
  builder: (_) => _PinEntryDialog(title: title, canRemove: canRemove),
);

class _PinEntryDialog extends StatefulWidget {
  const _PinEntryDialog({required this.title, required this.canRemove});

  final String title;
  final bool canRemove;

  @override
  State<_PinEntryDialog> createState() => _PinEntryDialogState();
}

class _PinEntryDialogState extends State<_PinEntryDialog> {
  final _first = TextEditingController();
  final _second = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _first.dispose();
    _second.dispose();
    super.dispose();
  }

  void _save() {
    final l10n = context.l10n;
    if (!AppLockService.validPin(_first.text)) {
      setState(() => _error = l10n.appLock_pinRule);
    } else if (_first.text != _second.text) {
      setState(() => _error = l10n.appLock_pinMismatch);
    } else {
      Navigator.pop(context, (pin: _first.text, remove: false));
    }
  }

  Widget _field(TextEditingController controller, String label, Key key) =>
      TextField(
        key: key,
        controller: controller,
        obscureText: true,
        keyboardType: TextInputType.number,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(8),
        ],
        decoration: InputDecoration(labelText: label),
      );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(widget.title),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.appLock_pinRule),
            const SizedBox(height: 8),
            _field(_first, l10n.appLock_pinField, const ValueKey('pin-new')),
            const SizedBox(height: 8),
            _field(
              _second,
              l10n.appLock_pinRepeat,
              const ValueKey('pin-repeat'),
            ),
            if (_error != null) ...[
              const SizedBox(height: 8),
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ],
        ),
      ),
      actions: [
        if (widget.canRemove)
          TextButton(
            onPressed: () => Navigator.pop(context, (pin: '', remove: true)),
            child: Text(l10n.common_remove),
          ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.common_cancel),
        ),
        FilledButton(
          key: const ValueKey('pin-save'),
          onPressed: _save,
          child: Text(l10n.common_save),
        ),
      ],
    );
  }
}
