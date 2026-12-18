import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:pointycastle/export.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/app_logger.dart';

/// Asks the phone to confirm it's the owner. Separate so tests needn't touch
/// the platform.
abstract interface class DeviceAuthenticator {
  /// Whether this device can check a fingerprint, face or screen lock.
  Future<bool> isAvailable();

  /// Shows the system prompt; true when the owner was confirmed.
  Future<bool> authenticate(String reason);
}

class LocalDeviceAuthenticator implements DeviceAuthenticator {
  final _auth = LocalAuthentication();

  @override
  Future<bool> isAvailable() async {
    try {
      return await _auth.isDeviceSupported();
    } on PlatformException catch (e) {
      appLogger.warn('Device lock check failed: $e');
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  @override
  Future<bool> authenticate(String reason) =>
      _auth.authenticate(localizedReason: reason);
}

/// What entering the duress PIN sends.
enum DuressAction {
  /// The SOS, repeating as usual, with no sign of it on screen.
  sos,

  /// One message the owner wrote, sent once.
  message,
}

/// The result of setting a PIN.
enum PinChange { saved, invalid, sameAsOther, needsPin }

/// Covers the app until the phone's owner is confirmed. Only the screen is
/// locked: the radio, alerts and background work carry on underneath.
class AppLockService extends ChangeNotifier {
  AppLockService(
    this._prefs, {
    DeviceAuthenticator? authenticator,
    DateTime Function()? now,
  }) : _authenticator = authenticator ?? LocalDeviceAuthenticator(),
       _now = now ?? DateTime.now {
    _enabled = _prefs.getBool(_key) ?? false;
    _locked = _enabled;
  }

  static const _key = 'app_lock_enabled';
  static const _pinKey = 'app_lock_pin';
  // Named plainly on purpose: the name is all a look at the settings file
  // would give away.
  static const _secondPinKey = 'app_lock_pin2';
  static const _secondActionKey = 'app_lock_pin2_action';
  static const _secondMessageKey = 'app_lock_pin2_text';

  /// Wrong PINs in a row before the lock screen makes you wait.
  static const maxPinTries = 5;
  static const pinBlock = Duration(seconds: 30);
  static const _rounds = 10000;

  /// Called when the app was opened with the duress PIN. Set by the app;
  /// must show nothing.
  void Function(DuressAction action, String message)? onDuress;

  /// Called when the app was opened with the owner's own PIN.
  void Function()? onOwnerPin;

  int _pinFailures = 0;
  DateTime? _pinBlockedUntil;
  bool _duressSession = false;

  bool get hasPin => _prefs.getString(_pinKey) != null;
  bool get hasDuressPin => hasPin && _prefs.getString(_secondPinKey) != null;

  /// Whether the app was last opened with the duress PIN. While true the
  /// settings show no trace of a duress PIN.
  bool get duressSession => _duressSession;

  /// Until when the lock screen takes no more PINs, or null.
  DateTime? get pinBlockedUntil {
    final until = _pinBlockedUntil;
    return until != null && until.isAfter(_now()) ? until : null;
  }

  DuressAction get duressAction =>
      _prefs.getString(_secondActionKey) == DuressAction.message.name
      ? DuressAction.message
      : DuressAction.sos;

  String get duressMessage => _prefs.getString(_secondMessageKey) ?? '';

  static bool validPin(String pin) => RegExp(r'^\d{4,8}$').hasMatch(pin);

  /// Asks the phone to confirm its owner, before a PIN is changed.
  Future<bool> confirmOwner(String reason) => _confirm(reason);

  Future<PinChange> setPin(String pin) async {
    if (!validPin(pin)) return PinChange.invalid;
    if (_matches(_secondPinKey, pin)) return PinChange.sameAsOther;
    await _prefs.setString(_pinKey, _seal(pin));
    notifyListeners();
    return PinChange.saved;
  }

  /// Removes the PIN, and the duress PIN with it: a duress PIN on its own
  /// would be the only PIN the lock screen takes.
  Future<void> clearPin() async {
    await _prefs.remove(_pinKey);
    await _prefs.remove(_secondPinKey);
    notifyListeners();
  }

  Future<PinChange> setDuressPin(String pin) async {
    if (!hasPin) return PinChange.needsPin;
    if (!validPin(pin)) return PinChange.invalid;
    if (_matches(_pinKey, pin)) return PinChange.sameAsOther;
    await _prefs.setString(_secondPinKey, _seal(pin));
    notifyListeners();
    return PinChange.saved;
  }

  Future<void> clearDuressPin() async {
    await _prefs.remove(_secondPinKey);
    notifyListeners();
  }

  Future<void> setDuressAction(DuressAction action, String message) async {
    await _prefs.setString(_secondActionKey, action.name);
    await _prefs.setString(_secondMessageKey, message.trim());
    notifyListeners();
  }

  /// Tries [pin] on the lock screen; true when the app opened. Either PIN
  /// opens it the same way, and the caller can't tell which it was.
  Future<bool> submitPin(String pin) async {
    if (!_locked) return true;
    if (!hasPin || pinBlockedUntil != null) return false;
    // Both are always checked, so a wrong PIN, the owner's and the duress
    // PIN all take the same time.
    final owner = _matches(_pinKey, pin);
    final duress = _matches(_secondPinKey, pin);
    if (!owner && !duress) {
      _pinFailures++;
      if (_pinFailures >= maxPinTries) _pinBlockedUntil = _now().add(pinBlock);
      notifyListeners();
      return false;
    }
    _pinFailures = 0;
    _pinBlockedUntil = null;
    _locked = false;
    _leftAt = null;
    _duressSession = duress && !owner;
    notifyListeners();
    try {
      if (_duressSession) {
        onDuress?.call(duressAction, duressMessage);
      } else {
        onOwnerPin?.call();
      }
    } catch (e) {
      appLogger.warn('After unlock: $e');
    }
    return true;
  }

  String _seal(String pin) {
    final random = Random.secure();
    final salt = Uint8List.fromList(
      List.generate(16, (_) => random.nextInt(256)),
    );
    return '${base64Encode(salt)}:${base64Encode(_derive(pin, salt))}';
  }

  static final _noSalt = Uint8List(16);

  /// Whether [pin] is the one saved under [key]. Does the same work when
  /// nothing is saved there.
  bool _matches(String key, String pin) {
    final parts = (_prefs.getString(key) ?? '').split(':');
    Uint8List? salt;
    Uint8List? want;
    if (parts.length == 2) {
      try {
        salt = base64Decode(parts[0]);
        want = base64Decode(parts[1]);
      } on FormatException {
        salt = null;
      }
    }
    final got = _derive(pin, salt ?? _noSalt);
    if (salt == null || want == null || want.length != got.length) {
      return false;
    }
    var diff = 0;
    for (var i = 0; i < got.length; i++) {
      diff |= got[i] ^ want[i];
    }
    return diff == 0;
  }

  static Uint8List _derive(String pin, Uint8List salt) {
    final derivator = PBKDF2KeyDerivator(HMac(SHA256Digest(), 64))
      ..init(Pbkdf2Parameters(salt, _rounds, 32));
    return derivator.process(Uint8List.fromList(utf8.encode(pin)));
  }

  /// Time away after which returning to the app asks again.
  static const grace = Duration(minutes: 1);

  final SharedPreferences _prefs;
  final DeviceAuthenticator _authenticator;
  final DateTime Function() _now;

  late bool _enabled;
  late bool _locked;
  bool _busy = false;
  DateTime? _leftAt;

  bool get enabled => _enabled;
  bool get locked => _locked;

  Future<bool> isAvailable() => _authenticator.isAvailable();

  /// Turns the lock on or off. Either way the owner must be confirmed first,
  /// so nobody can be locked out by a lock they never managed to open.
  /// Returns whether the change was made.
  Future<bool> setEnabled(bool value, String reason) async {
    if (value == _enabled) return true;
    if (!await _confirm(reason)) return false;
    _enabled = value;
    _locked = false;
    // Without the lock the PINs open nothing, so they go with it.
    if (!value) {
      await _prefs.remove(_pinKey);
      await _prefs.remove(_secondPinKey);
    }
    await _prefs.setBool(_key, value);
    notifyListeners();
    return true;
  }

  /// Asks for the owner, and opens the app if confirmed. A device that no
  /// longer has any screen lock opens straight away rather than trapping the
  /// user's data behind a prompt that can't be answered, unless a PIN is
  /// set: then the PIN still opens it.
  Future<void> unlock(String reason) async {
    if (!_locked || _busy) return;
    _busy = true;
    try {
      final available = await _authenticator.isAvailable();
      final open = available ? await _confirm(reason) : !hasPin;
      if (open) {
        _locked = false;
        _leftAt = null;
        _duressSession = false;
        notifyListeners();
      }
    } finally {
      _busy = false;
    }
  }

  Future<bool> _confirm(String reason) async {
    try {
      return await _authenticator.authenticate(reason);
    } on PlatformException catch (e) {
      appLogger.warn('Unlock failed: $e');
      return false;
    } on MissingPluginException {
      return false;
    } on Exception catch (e) {
      appLogger.warn('Unlock failed: $e');
      return false;
    }
  }

  /// Call when the app goes to the background.
  void onBackground() => _leftAt ??= _now();

  /// Call when the app comes back.
  void onForeground() {
    final left = _leftAt;
    _leftAt = null;
    if (!_enabled || _locked || left == null) return;
    if (_now().difference(left) >= grace) {
      _locked = true;
      notifyListeners();
    }
  }
}
