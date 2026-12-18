import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/services/app_lock_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Auth implements DeviceAuthenticator {
  bool available = true;
  bool answer = true;

  @override
  Future<bool> isAvailable() async => available;

  @override
  Future<bool> authenticate(String reason) async => answer;
}

void main() {
  late _Auth auth;
  late DateTime now;
  late SharedPreferences prefs;
  late List<(DuressAction, String)> duress;
  late int ownerOpens;

  Future<AppLockService> make() async {
    final lock = AppLockService(prefs, authenticator: auth, now: () => now)
      ..onDuress = ((action, message) => duress.add((action, message)))
      ..onOwnerPin = () => ownerOpens++;
    return lock;
  }

  /// A lock that is on, with the owner's PIN set, as after a cold start.
  Future<AppLockService> locked({String? duressPin}) async {
    final setup = await make();
    await setup.setEnabled(true, 'r');
    expect(await setup.setPin('2468'), PinChange.saved);
    if (duressPin != null) {
      expect(await setup.setDuressPin(duressPin), PinChange.saved);
    }
    final lock = await make();
    expect(lock.locked, isTrue);
    return lock;
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    auth = _Auth();
    now = DateTime(2026, 5, 1, 12);
    duress = [];
    ownerOpens = 0;
  });

  test('PINs are 4 to 8 digits', () {
    expect(AppLockService.validPin('1234'), isTrue);
    expect(AppLockService.validPin('12345678'), isTrue);
    expect(AppLockService.validPin('123'), isFalse);
    expect(AppLockService.validPin('123456789'), isFalse);
    expect(AppLockService.validPin('12a4'), isFalse);
    expect(AppLockService.validPin(''), isFalse);
  });

  test('the PIN is not stored as typed', () async {
    await locked(duressPin: '1357');
    for (final key in prefs.getKeys()) {
      final value = '${prefs.get(key)}';
      expect(value, isNot(contains('2468')), reason: key);
      expect(value, isNot(contains('1357')), reason: key);
      expect(key.toLowerCase(), isNot(contains('duress')));
    }
  });

  test('the owner PIN opens the app and says so only to the app', () async {
    final lock = await locked(duressPin: '1357');
    expect(await lock.submitPin('2468'), isTrue);
    expect(lock.locked, isFalse);
    expect(lock.duressSession, isFalse);
    expect(ownerOpens, 1);
    expect(duress, isEmpty);
  });

  test('the duress PIN opens the app the same way and raises the '
      'alert', () async {
    final lock = await locked(duressPin: '1357');
    expect(await lock.submitPin('1357'), isTrue);
    expect(lock.locked, isFalse);
    expect(lock.duressSession, isTrue);
    expect(duress, [(DuressAction.sos, '')]);
    expect(ownerOpens, 0);
  });

  test('the chosen action and message reach the alert', () async {
    final setup = await locked(duressPin: '1357');
    await setup.setDuressAction(DuressAction.message, ' Call the house ');
    final lock = await make();
    await lock.submitPin('1357');
    expect(duress, [(DuressAction.message, 'Call the house')]);
  });

  test('a wrong PIN keeps the app locked and alerts nobody', () async {
    final lock = await locked(duressPin: '1357');
    expect(await lock.submitPin('0000'), isFalse);
    expect(lock.locked, isTrue);
    expect(duress, isEmpty);
    expect(ownerOpens, 0);
  });

  test('five wrong PINs make the lock screen wait', () async {
    final lock = await locked(duressPin: '1357');
    for (var i = 0; i < AppLockService.maxPinTries; i++) {
      await lock.submitPin('0000');
    }
    expect(lock.pinBlockedUntil, isNotNull);
    // Even the right PINs wait, and the duress PIN raises nothing.
    expect(await lock.submitPin('2468'), isFalse);
    expect(await lock.submitPin('1357'), isFalse);
    expect(duress, isEmpty);
    now = now.add(AppLockService.pinBlock);
    expect(lock.pinBlockedUntil, isNull);
    expect(await lock.submitPin('2468'), isTrue);
  });

  test('the two PINs must differ', () async {
    final lock = await make();
    await lock.setEnabled(true, 'r');
    expect(await lock.setDuressPin('1357'), PinChange.needsPin);
    await lock.setPin('2468');
    expect(await lock.setDuressPin('2468'), PinChange.sameAsOther);
    expect(await lock.setDuressPin('12'), PinChange.invalid);
    expect(await lock.setDuressPin('1357'), PinChange.saved);
    expect(await lock.setPin('1357'), PinChange.sameAsOther);
    expect(lock.hasDuressPin, isTrue);
  });

  test('removing the PIN removes the duress PIN with it', () async {
    final lock = await locked(duressPin: '1357');
    await lock.submitPin('2468');
    await lock.clearPin();
    expect(lock.hasPin, isFalse);
    expect(lock.hasDuressPin, isFalse);
    final next = await make();
    expect(await next.submitPin('1357'), isFalse);
    expect(duress, isEmpty);
  });

  test('turning the lock off removes both PINs', () async {
    final lock = await locked(duressPin: '1357');
    await lock.submitPin('2468');
    expect(await lock.setEnabled(false, 'r'), isTrue);
    expect(lock.hasPin, isFalse);
    expect(lock.hasDuressPin, isFalse);
  });

  test('without a duress PIN only the owner PIN opens the app', () async {
    final lock = await locked();
    expect(await lock.submitPin('1357'), isFalse);
    expect(await lock.submitPin('2468'), isTrue);
    expect(duress, isEmpty);
  });

  test('fingerprint or face unlock is never a duress unlock', () async {
    final lock = await locked(duressPin: '1357');
    await lock.submitPin('1357');
    expect(lock.duressSession, isTrue);
    lock
      ..onBackground()
      ..onForeground();
    now = now.add(const Duration(minutes: 5));
    lock.onBackground();
    now = now.add(const Duration(minutes: 5));
    lock.onForeground();
    expect(lock.locked, isTrue);
    await lock.unlock('r');
    expect(lock.locked, isFalse);
    expect(lock.duressSession, isFalse);
    expect(duress, hasLength(1));
  });

  test('with a PIN set, a phone that lost its screen lock still asks '
      'for the PIN', () async {
    final lock = await locked();
    auth.available = false;
    await lock.unlock('r');
    expect(lock.locked, isTrue);
    expect(await lock.submitPin('2468'), isTrue);
  });
}
