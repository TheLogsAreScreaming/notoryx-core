import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/models/repeater_regions.dart';

void main() {
  test('reads the tree, flood flags and home region', () {
    final list = parseRepeaterRegions(
      '* F\n us F\n  us-east^ F\n   us-va\n  us-south F\n',
    )!;
    expect(list.complete, isTrue);
    expect(
      [for (final r in list.regions) (r.name, r.depth, r.floodAllowed)],
      [
        ('*', 0, true),
        ('us', 1, true),
        ('us-east', 2, true),
        ('us-va', 3, false),
        ('us-south', 2, true),
      ],
    );
    expect(list.regions.where((r) => r.isHome).single.name, 'us-east');
  });

  test('a repeater with no regions still has the unscoped one', () {
    final list = parseRepeaterRegions('*^\n')!;
    expect(list.regions.single.isUnscoped, isTrue);
    expect(list.regions.single.floodAllowed, isFalse);
    expect(list.regions.single.isHome, isTrue);
  });

  test('error replies are not a region list', () {
    expect(parseRepeaterRegions('Unknown command'), isNull);
    expect(parseRepeaterRegions('Err - ??\n'), isNull);
    expect(parseRepeaterRegions(''), isNull);
  });

  test('a cut-off name is dropped, then filled in from the name lists', () {
    final cut = parseRepeaterRegions('* F\n us F\n  us-va F\n  us-va-r')!;
    expect([for (final r in cut.regions) r.name], ['*', 'us', 'us-va']);
    expect(cut.complete, isFalse);

    final full = cut.merge('*,us,us-va', 'us-va-roa,us-va-sw');
    expect(full.complete, isTrue);
    expect(full.outOfPlace, isTrue);
    expect(full.regions.last.name, 'us-va-sw');
    expect(full.regions.last.floodAllowed, isFalse);
  });

  test('a long reply that happens to end on a full line is not trusted', () {
    final reply =
        '* F\n${[for (var i = 0; i < 14; i++) ' region-$i F\n'].join()}';
    expect(reply.length, greaterThan(150));
    expect(parseRepeaterRegions(reply)!.complete, isFalse);
  });

  test('name lists that are cut off or missing leave it incomplete', () {
    final cut = parseRepeaterRegions('* F\n us')!;
    final long = [for (var i = 10; i < 30; i++) 'region-$i'].join(',');
    final merged = cut.merge(long, '-none-');
    expect(merged.complete, isFalse);
    expect(merged.regions.last.name, 'region-28');
    expect(cut.merge('Err - ??', null).complete, isFalse);
  });
}
