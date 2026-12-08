import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:citylens/app.dart';
import 'package:citylens/features/auth/presentation/splash_screen.dart';

TextDirection directionOnSplash(WidgetTester tester) =>
    Directionality.of(tester.element(find.byType(SplashScreen)));

/// מדמה שפת מכשיר ומפעיל את האפליקציה.
// ✔ תיקון: שפת המכשיר נקבעת במפורש בכל בדיקה (עד עכשיו נשענו על האנגלית
// של סביבת הבדיקה כ"שפה לא נתמכת", ועכשיו אנגלית נתמכת).
Future<void> pumpWithDeviceLocale(WidgetTester tester, Locale locale) async {
  tester.platformDispatcher.localesTestValue = [locale];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  await tester.pumpWidget(const CityLensApp());
}

void main() {
  group('Start language follows the device', () {
    final cases = <Locale, String>{
      const Locale('he', 'IL'): 'בחירת שפה',
      const Locale('ar', 'IL'): 'اختيار اللغة',
      const Locale('en', 'US'): 'Choose language',
      // שפה לא נתמכת → עברית.
      const Locale('fr', 'FR'): 'בחירת שפה',
    };
    cases.forEach((device, title) {
      testWidgets('device $device → "$title"', (tester) async {
        await pumpWithDeviceLocale(tester, device);
        expect(find.text(title), findsOneWidget);
      });
    });
  });

  // ✔ תיקון: בדיקת כיוון לכל אחת משלוש השפות.
  group('Text direction', () {
    final cases = <String, (String, TextDirection)>{
      'עברית': ('בחירת שפה', TextDirection.rtl),
      'العربية': ('اختيار اللغة', TextDirection.rtl),
      'English': ('Choose language', TextDirection.ltr),
    };
    cases.forEach((button, expected) {
      testWidgets('picking $button → ${expected.$2}', (tester) async {
        // מתחילים משפה שונה מזו שבוחרים, כדי שהבחירה באמת תשנה משהו.
        await pumpWithDeviceLocale(
          tester,
          button == 'English' ? const Locale('he') : const Locale('en'),
        );

        await tester.tap(find.text(button));
        await tester.pumpAndSettle();

        expect(find.text(expected.$1), findsOneWidget);
        expect(directionOnSplash(tester), expected.$2);
      });
    });
  });

  testWidgets('Language buttons are at least 48x48 and exposed as buttons', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pumpWithDeviceLocale(tester, const Locale('he'));

    for (final name in ['עברית', 'العربية', 'English']) {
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
