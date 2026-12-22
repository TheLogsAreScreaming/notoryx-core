import 'dart:math' as math;

import '../models/contact.dart';

/// Spots node names made to look like a favourite's name: the same name on
/// a different radio, look-alike letters (a Cyrillic "а" for "a", "0" for
/// "o"), or one character changed. Anyone can set any name, so a match is a
/// hint to check with the owner, never proof.
abstract final class NameLookalike {
  /// Letters from other alphabets that look like a Latin letter.
  static const _otherAlphabets = {
    'а': 'a', 'е': 'e', 'о': 'o', 'р': 'p', 'с': 'c', 'у': 'y', 'х': 'x', //
    'і': 'i', 'в': 'b', 'м': 'm', 'н': 'h', 'т': 't', 'к': 'k', 'ј': 'j',
    'ѕ': 's', 'ԁ': 'd', 'ɡ': 'g', 'һ': 'h', 'κ': 'k', 'ο': 'o', 'ν': 'v',
    'α': 'a', 'ρ': 'p', 'τ': 't', 'ι': 'i',
  };

  /// Digits and symbols that stand in for a letter, and "i" next to "l".
  static const _shapes = {
    '0': 'o', '1': 'l', 'i': 'l', '|': 'l', '3': 'e', '4': 'a', '5': 's', //
    '7': 't', '8': 'b', '\$': 's', '@': 'a',
  };

  static final _nonAsciiLetter = RegExp(r'\p{L}', unicode: true);
  static final _notLetterOrDigit = RegExp(r'[^\p{L}\p{N}]', unicode: true);
  static final _unitName = RegExp(r'^(.*?)(\d*)$');

  /// [name] lower-cased, look-alike characters folded together, and spaces,
  /// punctuation, emoji and symbols removed.
  static String fold(String name) {
    final b = StringBuffer();
    for (final rune in name.toLowerCase().runes) {
      var ch = String.fromCharCode(rune);
      ch = _otherAlphabets[ch] ?? ch;
      ch = _shapes[ch] ?? ch;
      final isAscii = rune < 0x80 || ch.codeUnitAt(0) < 0x80;
      if (isAscii
          ? (ch.codeUnitAt(0) >= 0x61 && ch.codeUnitAt(0) <= 0x7a) ||
                (ch.codeUnitAt(0) >= 0x30 && ch.codeUnitAt(0) <= 0x39)
          : _nonAsciiLetter.hasMatch(ch)) {
        b.write(ch);
      }
    }
    return b.toString().replaceAll('rn', 'm').replaceAll('vv', 'w');
  }

  /// Whether [candidate] looks like [trusted]. Identical names count: two
  /// radios with one name is how impersonation usually starts. Numbered
  /// units of one group ("Relay 1" and "Relay 2") don't.
  static bool looksLike(String candidate, String trusted) =>
      _like(candidate, fold(candidate), trusted, fold(trusted));

  static bool _like(String rawA, String a, String rawB, String b) {
    if (a.isEmpty || b.isEmpty) return false;
    if (a == b) return true;
    if (_unitNumbersOnly(rawA, rawB)) return false;
    if (math.min(a.length, b.length) < 5) return false;
    return _withinOneEdit(a, b);
  }

  /// The favourite of the same kind that [contact]'s name imitates, or null.
  /// [contacts] holds the favourites to check against.
  static Contact? imitates(Contact contact, Iterable<Contact> contacts) {
    if (contact.isFavorite) return null;
    final trusted = _favourites(contacts);
    if (trusted.isEmpty) return null;
    return _firstImitated(contact, fold(contact.name), trusted);
  }

  /// Every contact in [contacts] whose name imitates a favourite of the same
  /// kind, by public key hex, with the favourite it imitates.
  static Map<String, Contact> imitators(Iterable<Contact> contacts) {
    final trusted = _favourites(contacts);
    if (trusted.isEmpty) return const {};
    final found = <String, Contact>{};
    for (final c in contacts) {
      if (c.isFavorite) continue;
      final like = _firstImitated(c, fold(c.name), trusted);
      if (like != null) found[c.publicKeyHex] = like;
    }
    return found;
  }

  static List<({Contact contact, String folded})> _favourites(
    Iterable<Contact> contacts,
  ) {
    final seen = <String>{};
    return [
      for (final c in contacts)
        if (c.isFavorite && seen.add(c.publicKeyHex))
          (contact: c, folded: fold(c.name)),
    ];
  }

  static Contact? _firstImitated(
    Contact c,
    String folded,
    List<({Contact contact, String folded})> trusted,
  ) {
    for (final t in trusted) {
      if (t.contact.type != c.type) continue;
      if (t.contact.publicKeyHex == c.publicKeyHex) continue;
      if (_like(c.name, folded, t.contact.name, t.folded)) return t.contact;
    }
    return null;
  }

  static bool _unitNumbersOnly(String a, String b) {
    final pa = a.toLowerCase().replaceAll(_notLetterOrDigit, '');
    final pb = b.toLowerCase().replaceAll(_notLetterOrDigit, '');
    final ma = _unitName.firstMatch(pa)!;
    final mb = _unitName.firstMatch(pb)!;
    return ma.group(1) == mb.group(1) &&
        ma.group(1)!.isNotEmpty &&
        ma.group(2) != mb.group(2);
  }

  static bool _withinOneEdit(String a, String b) {
    if ((a.length - b.length).abs() > 1) return false;
    var i = 0, j = 0, edits = 0;
    while (i < a.length && j < b.length) {
      if (a[i] == b[j]) {
        i++;
        j++;
        continue;
      }
      if (++edits > 1) return false;
      if (a.length > b.length) {
        i++;
      } else if (b.length > a.length) {
        j++;
      } else {
        i++;
        j++;
      }
    }
    return edits + (a.length - i) + (b.length - j) <= 1;
  }
}
