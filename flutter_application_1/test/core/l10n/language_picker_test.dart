import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:citylens/app.dart';
import 'package:citylens/features/auth/presentation/splash_screen.dart';

TextDirection directionOnSplash(WidgetTester tester) =>
    Directionality.of(tester.element(find.byType(SplashScreen)));

void main() {
  testWidgets('Starts in Hebrew, RTL, when the device language is not '
      'supported', (tester) async {
    // מכשיר הבדיקה באנגלית → נופלים לשפה הראשונה ברשימה (עברית).
    await tester.pumpWidget(const CityLensApp());

    expect(find.text('בחירת שפה'), findsOneWidget);
    expect(directionOnSplash(tester), TextDirection.rtl);
  });

  testWidgets('Picking Arabic switches the texts and stays RTL', (
    tester,
  ) async {
    await tester.pumpWidget(const CityLensApp());

    await tester.tap(find.text('العربية'));
    await tester.pumpAndSettle();

    expect(find.text('اختيار اللغة'), findsOneWidget);
    expect(find.text('בחירת שפה'), findsNothing);
    expect(directionOnSplash(tester), TextDirection.rtl);

    // ובחזרה לעברית.
    await tester.tap(find.text('עברית'));
    await tester.pumpAndSettle();
    expect(find.text('בחירת שפה'), findsOneWidget);
  });

  testWidgets('Language buttons are at least 48x48 and exposed as buttons', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(const CityLensApp());

    for (final name in ['עברית', 'العربية']) {
      final button = find.ancestor(
        of: find.text(name),
        matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
      );
      final size = tester.getSize(button.first);
      expect(size.width, greaterThanOrEqualTo(48), reason: name);
      expect(size.height, greaterThanOrEqualTo(48), reason: name);

      expect(
        tester.getSemantics(find.text(name)),
        isSemantics(isButton: true, label: name),
        reason: name,
      );
    }
    semantics.dispose();
  });
}
