import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:citylens/app.dart';
import 'package:citylens/features/auth/presentation/splash_screen.dart';

/// מפעיל את האפליקציה בשפת מכשיר נתונה.
Future<void> pumpApp(WidgetTester tester, Locale locale) async {
  tester.platformDispatcher.localesTestValue = [locale];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  await tester.pumpWidget(const CityLensApp());
}

Future<void> tapText(WidgetTester tester, String text) async {
  await tester.tap(find.text(text));
  await tester.pumpAndSettle();
}

/// לוחץ על חץ החזרה ב-AppBar. לא tester.pageBack(): הוא מחפש לפי הטקסט האנגלי "Back",
/// ובעברית ובערבית ה-tooltip מתורגם.
Future<void> tapBack(WidgetTester tester) async {
  await tester.tap(find.byType(BackButton));
  await tester.pumpAndSettle();
}

/// האם אפשר לחזור מהמסך הנוכחי (יש מסך מתחתיו).
bool canPop(WidgetTester tester) =>
    tester.state<NavigatorState>(find.byType(Navigator)).canPop();

void main() {
  group('Hebrew (RTL)', () {
    const he = Locale('he');

    testWidgets('Splash → Continue → sign-in, and back to splash', (
      tester,
    ) async {
      await pumpApp(tester, he);
      await tapText(tester, 'המשך');
      expect(find.text('כניסה'), findsOneWidget);

      await tapBack(tester);
      expect(find.byType(SplashScreen), findsOneWidget);
    });

    // כל כפתור כניסה זמני מוביל למסך הבית של התפקיד, בלי "חזרה" למסך הכניסה.
    final homes = <String, String>{
      'כניסה כתושב (זמני)': 'הדיווחים שלי',
      'כניסה כצוות אחזקה (זמני)': 'מסלול היום',
      'כניסה כמנהל (זמני)': 'לוח בקרה',
    };
    homes.forEach((button, homeTitle) {
      testWidgets('"$button" → "$homeTitle"', (tester) async {
        await pumpApp(tester, he);
        await tapText(tester, 'המשך');
        await tapText(tester, button);

        expect(find.text(homeTitle), findsOneWidget);
        expect(canPop(tester), isFalse);
        expect(find.byType(BackButton), findsNothing);
      });
    });

    testWidgets('Crew: route → task details → back', (tester) async {
      await pumpApp(tester, he);
      await tapText(tester, 'המשך');
      await tapText(tester, 'כניסה כצוות אחזקה (זמני)');
      await tapText(tester, 'פרטי משימה');
      expect(find.text('פרטי משימה'), findsOneWidget);

      await tapBack(tester);
      expect(find.text('מסלול היום'), findsOneWidget);
    });

    testWidgets('Resident: my reports → new report → back, arrow on the '
        'right', (tester) async {
      await pumpApp(tester, he);
      await tapText(tester, 'המשך');
      await tapText(tester, 'כניסה כתושב (זמני)');
      await tapText(tester, 'דיווח על תקלה');

      // ב-RTL כפתור החזרה בצד ימין של המסך.
      final width =
          tester.view.physicalSize.width / tester.view.devicePixelRatio;
      expect(
        tester.getCenter(find.byType(BackButton)).dx,
        greaterThan(width / 2),
      );

      await tapBack(tester);
      expect(find.text('הדיווחים שלי'), findsOneWidget);
    });
  });

  testWidgets('Arabic: sign-in button text and crew home', (tester) async {
    await pumpApp(tester, const Locale('ar'));
    await tapText(tester, 'متابعة');
    expect(find.text('تسجيل الدخول'), findsOneWidget);

    await tapText(tester, 'الدخول بصفة طاقم الصيانة (مؤقت)');
    expect(find.text('مسار اليوم'), findsOneWidget);
  });

  testWidgets('English (LTR): sign in, open a screen, back arrow on the left '
      'and it works', (tester) async {
    await pumpApp(tester, const Locale('en'));
    await tapText(tester, 'Continue');
    expect(find.text('Sign in'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.text('Sign in'))),
      TextDirection.ltr,
    );

    await tapText(tester, 'Sign in as Maintenance crew (temporary)');
    await tapText(tester, 'Drive mode');
    expect(find.text('Drive mode'), findsOneWidget);

    // ב-LTR כפתור החזרה בצד שמאל של המסך.
    final width = tester.view.physicalSize.width / tester.view.devicePixelRatio;
    expect(tester.getCenter(find.byType(BackButton)).dx, lessThan(width / 2));

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text("Today's route"), findsOneWidget);
  });
}
