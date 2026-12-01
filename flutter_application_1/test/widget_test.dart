// ✔ תיקון: בדיקת המונה של הדוגמה הוחלפה בבדיקה שהאפליקציה עולה עם ה-theme שלנו.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:citylens/app.dart';
import 'package:citylens/core/theme/app_colors.dart';
import 'package:citylens/features/auth/presentation/splash_screen.dart';

void main() {
  testWidgets('App starts on the splash screen with the CityLens theme', (
    tester,
  ) async {
    await tester.pumpWidget(const CityLensApp());

    expect(find.byType(SplashScreen), findsOneWidget);

    final context = tester.element(find.byType(SplashScreen));
    expect(Theme.of(context).colorScheme.primary, AppColors.primary);
    expect(Theme.of(context).scaffoldBackgroundColor, AppColors.background);

    // הגודל בפועל, אחרי ש-Flutter מיזג את טבלת הגדלים (NFR-10).
    final text = Theme.of(context).textTheme;
    expect(text.bodySmall!.fontSize, greaterThanOrEqualTo(16));
    expect(text.labelSmall!.fontSize, greaterThanOrEqualTo(16));
  });
}
