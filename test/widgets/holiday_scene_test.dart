import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/theme/mesh_theme.dart';
import 'package:meshcore_open/widgets/ember_backdrop.dart';
import 'package:meshcore_open/widgets/holiday_scene.dart';

void main() {
  tearDown(() => MeshPalette.current = BastionTheme.fallback.palette);

  Future<void> pump(WidgetTester tester, BastionTheme theme) {
    MeshPalette.current = theme.palette;
    return tester.pumpWidget(
      MaterialApp(
        theme: MeshTheme.forPalette(theme.palette),
        home: EmberBackdrop(key: ValueKey(theme), child: const SizedBox()),
      ),
    );
  }

  testWidgets('only the Holiday theme shows the characters', (tester) async {
    for (final theme in BastionTheme.values) {
      await pump(tester, theme);
      expect(
        find.byType(HolidayScene),
        theme == BastionTheme.holiday ? findsOneWidget : findsNothing,
        reason: theme.id,
      );
    }
  });

  testWidgets('the picture is bundled and takes no taps', (tester) async {
    expect(
      (await rootBundle.load(HolidayScene.asset)).lengthInBytes,
      isPositive,
    );
    await pump(tester, BastionTheme.holiday);
    expect(
      find.descendant(
        of: find.byType(HolidayScene),
        matching: find.byType(IgnorePointer),
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('Home can keep the characters out from behind its text', (
    tester,
  ) async {
    MeshPalette.current = BastionTheme.holiday.palette;
    await tester.pumpWidget(
      MaterialApp(
        theme: MeshTheme.forPalette(BastionTheme.holiday.palette),
        home: const EmberBackdrop(
          holidayCharacters: false,
          child: Center(child: HolidayBanner()),
        ),
      ),
    );
    // Only the banner's own copy, at full brightness.
    expect(find.byType(Image), findsOneWidget);
    final scene = tester.widget<HolidayScene>(
      find.descendant(
        of: find.byType(HolidayBanner),
        matching: find.byType(HolidayScene),
      ),
    );
    expect(scene.opacity, 1);
    expect(tester.takeException(), isNull);
  });

  test('text stays readable over the white parts of the faint picture', () {
    final p = BastionTheme.holiday.palette;
    final white = Color.lerp(
      p.bg,
      const Color(0xFFFFFFFF),
      HolidayScene.behindText,
    )!;
    double contrast(Color a, Color b) {
      final x = a.computeLuminance(), y = b.computeLuminance();
      return x > y ? (x + .05) / (y + .05) : (y + .05) / (x + .05);
    }

    for (final ink in [p.ink, p.ink2, p.ink3, p.ink4, p.accent]) {
      expect(contrast(ink, white), greaterThanOrEqualTo(4.5), reason: '$ink');
    }
  });
}
