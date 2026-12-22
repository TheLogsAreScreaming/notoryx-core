import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/services/name_lookalike.dart';

Contact _contact(
  String name,
  int key, {
  bool favourite = false,
  int type = advTypeChat,
}) => Contact(
  publicKey: Uint8List.fromList(List.filled(32, key)),
  name: name,
  type: type,
  flags: favourite ? contactFlagFavorite : 0,
  pathLength: -1,
  path: Uint8List(0),
  lastSeen: DateTime(2026, 12, 21),
);

void main() {
  group('looksLike', () {
    test('the same name counts', () {
      expect(NameLookalike.looksLike('Marta', 'Marta'), isTrue);
      expect(NameLookalike.looksLike('MARTA', 'marta'), isTrue);
    });

    test('spaces, punctuation and emoji are ignored', () {
      expect(NameLookalike.looksLike('Marta K.', 'MartaK'), isTrue);
      expect(NameLookalike.looksLike('🔥 Marta', 'Marta'), isTrue);
    });

    test('letters from another alphabet count', () {
      // Cyrillic "а" and "і" in place of the Latin letters.
      expect(NameLookalike.looksLike('Mаrtа', 'Marta'), isTrue);
      expect(NameLookalike.looksLike('Marіa', 'Maria'), isTrue);
      expect(NameLookalike.looksLike('Мaria', 'Maria'), isTrue);
    });

    test('digits and symbols standing in for letters count', () {
      expect(NameLookalike.looksLike('R0ger', 'Roger'), isTrue);
      expect(NameLookalike.looksLike('M4rta', 'Marta'), isTrue);
      expect(NameLookalike.looksLike('Marla', 'Maria'), isTrue);
    });

    test('"rn" next to "m" counts', () {
      expect(NameLookalike.looksLike('Marnie', 'Mamie'), isTrue);
    });

    test('one changed character counts for names of five or more', () {
      expect(NameLookalike.looksLike('Hill Repeatr', 'Hill Repeater'), isTrue);
      expect(NameLookalike.looksLike('Marsha', 'Marcha'), isTrue);
    });

    test('short names must match exactly', () {
      expect(NameLookalike.looksLike('Bob', 'Rob'), isFalse);
      expect(NameLookalike.looksLike('Bob', 'BOB'), isTrue);
    });

    test('two changed characters do not count', () {
      expect(NameLookalike.looksLike('Marcus', 'Marlon'), isFalse);
    });

    test('numbered units of one group do not count', () {
      expect(NameLookalike.looksLike('Relay 2', 'Relay 1'), isFalse);
      expect(NameLookalike.looksLike('Hilltop-3', 'Hilltop-4'), isFalse);
    });

    test('unrelated names do not count', () {
      expect(NameLookalike.looksLike('Alice', 'Marta'), isFalse);
    });

    test('an empty folded name never counts', () {
      expect(NameLookalike.looksLike('🔥', '🔥'), isFalse);
      expect(NameLookalike.looksLike('', 'Marta'), isFalse);
    });
  });

  group('imitators', () {
    test('flags a different radio using a favourite\'s name', () {
      final marta = _contact('Marta', 1, favourite: true);
      final fake = _contact('Mаrtа', 2);
      final found = NameLookalike.imitators([marta, fake]);
      expect(found.keys, [fake.publicKeyHex]);
      expect(found[fake.publicKeyHex], same(marta));
    });

    test('never flags a favourite, or a contact against itself', () {
      final marta = _contact('Marta', 1, favourite: true);
      final other = _contact('Marta', 2, favourite: true);
      expect(NameLookalike.imitators([marta, other]), isEmpty);
      expect(NameLookalike.imitators([marta, _contact('Marta', 1)]), isEmpty);
    });

    test('does nothing without a favourite', () {
      expect(
        NameLookalike.imitators([_contact('Marta', 1), _contact('Marta', 2)]),
        isEmpty,
      );
    });

    test('only compares nodes of the same kind', () {
      final marta = _contact('Marta', 1, favourite: true);
      final repeater = _contact('Marta', 2, type: advTypeRepeater);
      expect(NameLookalike.imitators([marta, repeater]), isEmpty);
      final favRepeater = _contact(
        'Hill Repeater',
        3,
        favourite: true,
        type: advTypeRepeater,
      );
      final fakeRepeater = _contact('Hill Repeatr', 4, type: advTypeRepeater);
      expect(NameLookalike.imitators([favRepeater, fakeRepeater]).keys, [
        fakeRepeater.publicKeyHex,
      ]);
    });

    test('imitates matches imitators for one contact', () {
      final marta = _contact('Marta', 1, favourite: true);
      final fake = _contact('M4rta', 2);
      final stranger = _contact('Alice', 3);
      expect(NameLookalike.imitates(fake, [marta, fake, stranger]), marta);
      expect(NameLookalike.imitates(stranger, [marta, stranger]), isNull);
      expect(NameLookalike.imitates(marta, [marta, fake]), isNull);
    });
  });
}
