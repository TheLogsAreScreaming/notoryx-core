import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../services/app_lock_service.dart';
import '../theme/mesh_theme.dart';
import 'sos_panel.dart';

/// Hides [child] behind an unlock screen while the app lock is closed.
class AppLockGate extends StatefulWidget {
  const AppLockGate({super.key, required this.child});

  final Widget child;

  @override
  State<AppLockGate> createState() => _AppLockGateState();
}

class _AppLockGateState extends State<AppLockGate> with WidgetsBindingObserver {
  late final AppLockService _lock = context.read<AppLockService>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.paused || AppLifecycleState.hidden:
        _lock.onBackground();
      case AppLifecycleState.resumed:
        _lock.onForeground();
      case AppLifecycleState.inactive || AppLifecycleState.detached:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final locked = context.watch<AppLockService>().locked;
    return Stack(
      fit: StackFit.expand,
      children: [
        ExcludeSemantics(
          excluding: locked,
          child: IgnorePointer(
            ignoring: locked,
            child: Visibility.maintain(visible: !locked, child: widget.child),
          ),
        ),
        if (locked) const _UnlockScreen(),
      ],
    );
  }
}

class _UnlockScreen extends StatefulWidget {
  const _UnlockScreen();

  @override
  State<_UnlockScreen> createState() => _UnlockScreenState();
}

class _UnlockScreenState extends State<_UnlockScreen> {
  final _pin = TextEditingController();
  bool _wrong = false;
  bool _checking = false;
  Timer? _blockTick;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // With a PIN set the system prompt isn't pushed at the user: they may
      // need to type a PIN instead.
      if (mounted && !context.read<AppLockService>().hasPin) _unlock();
    });
  }

  @override
  void dispose() {
    _blockTick?.cancel();
    _pin.dispose();
    super.dispose();
  }

  void _unlock() =>
      context.read<AppLockService>().unlock(context.l10n.appLock_reason);

  Future<void> _submit() async {
    final lock = context.read<AppLockService>();
    final pin = _pin.text;
    if (_checking || pin.isEmpty || lock.pinBlockedUntil != null) return;
    setState(() => _checking = true);
    final opened = await lock.submitPin(pin);
    if (!mounted) return;
    _pin.clear();
    setState(() {
      _checking = false;
      _wrong = !opened;
    });
    if (lock.pinBlockedUntil != null) _watchBlock();
  }

  /// Redraws once a second while PIN entry is blocked, for the countdown.
  void _watchBlock() {
    _blockTick?.cancel();
    _blockTick = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return timer.cancel();
      if (context.read<AppLockService>().pinBlockedUntil == null) {
        timer.cancel();
      }
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lock = context.watch<AppLockService>();
    final blocked = lock.pinBlockedUntil;
    final String? error = blocked != null
        ? l10n.appLock_pinBlocked(
            blocked.difference(DateTime.now()).inSeconds.clamp(1, 600),
          )
        : _wrong
        ? l10n.appLock_pinWrong
        : null;
    return Material(
      color: Theme.of(context).colorScheme.surface,
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(MeshSpace.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.lock_outline, size: 56),
                const SizedBox(height: MeshSpace.lg),
                Text(
                  l10n.appLock_locked,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: MeshSpace.lg),
                if (lock.hasPin) ...[
                  TextField(
                    key: const ValueKey('lock-pin'),
                    controller: _pin,
                    enabled: blocked == null && !_checking,
                    obscureText: true,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(8),
                    ],
                    textAlign: TextAlign.center,
                    onSubmitted: (_) => _submit(),
                    decoration: InputDecoration(
                      labelText: l10n.appLock_pinField,
                      errorText: error,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: MeshSpace.sm),
                  FilledButton(
                    key: const ValueKey('lock-pin-submit'),
                    onPressed: blocked == null && !_checking ? _submit : null,
                    child: Text(l10n.appLock_pinUnlock),
                  ),
                  const SizedBox(height: MeshSpace.sm),
                  OutlinedButton.icon(
                    onPressed: _unlock,
                    icon: const Icon(Icons.fingerprint),
                    label: Text(l10n.appLock_unlock),
                  ),
                ] else
                  FilledButton.icon(
                    onPressed: _unlock,
                    icon: const Icon(Icons.fingerprint),
                    label: Text(l10n.appLock_unlock),
                  ),
                const SizedBox(height: MeshSpace.lg * 2),
                const LockScreenSos(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
