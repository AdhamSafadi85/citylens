import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'app_colors.dart';

/// ה-Theme של האפליקציה. כל הצבעים מגיעים מ-AppColors בלבד.
abstract final class AppTheme {
  /// NotoSans ראשון: אותיות לטיניות וספרות (אימייל, מספרים) ייראו אותו דבר בשתי השפות.
  /// עברית וערבית לא קיימות בו, ולכן Flutter עובר אוטומטית לגופן הבא ברשימה.
  static const fontFamily = 'NotoSans';
  static const fontFamilyFallback = ['NotoSansHebrew', 'NotoSansArabic'];

  /// גודל מינימלי לטקסט ולאזור לחיצה (NFR-10).
  static const minFontSize = 16.0;
  static const minTapSize = 48.0;

  static ThemeData light() {
    // accent לא נכנס כאן בכוונה: רכיבי Material משתמשים ב-secondary אוטומטית,
    // והכתום שמור לפעולה אחת בכל מסך.
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      secondary: AppColors.primary,
      onSecondary: AppColors.onPrimary,
      error: AppColors.error,
      onError: AppColors.onError,
      surface: AppColors.surface,
      onSurface: AppColors.text,
      onSurfaceVariant: AppColors.textSecondary,
    );

    final base = ThemeData(
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.background,
      fontFamily: fontFamily,
      fontFamilyFallback: fontFamilyFallback,
      materialTapTargetSize: MaterialTapTargetSize.padded,
    );

    const buttonMinSize = Size(minTapSize, minTapSize);
    const buttonText = TextStyle(
      fontSize: minFontSize,
      fontWeight: FontWeight.w600,
    );

    return base.copyWith(
      textTheme: _withMinSizes(base.textTheme),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: buttonMinSize,
          textStyle: buttonText,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: buttonMinSize,
          textStyle: buttonText,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: buttonMinSize,
          textStyle: buttonText,
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(),
        constraints: BoxConstraints(minHeight: minTapSize),
      ),
    );
  }

  /// ב-ThemeData.textTheme יש רק צבעים, בלי גדלים. הגדלים (11–14 בחלקם) מגיעים
  /// מטבלת הגדלים של Material ומתמזגים מאוחר יותר — ושם הערך שלנו גובר.
  /// לכן לוקחים כל גודל מהטבלה וקובעים אותו במפורש, לפחות 16.
  static TextTheme _withMinSizes(TextTheme t) {
    final sizes = Typography.material2021().englishLike;

    TextStyle? atLeast(TextStyle? s, TextStyle? geometry) {
      final size = math.max(geometry?.fontSize ?? minFontSize, minFontSize);
      return s?.copyWith(fontSize: size);
    }

    return t.copyWith(
      displayLarge: atLeast(t.displayLarge, sizes.displayLarge),
      displayMedium: atLeast(t.displayMedium, sizes.displayMedium),
      displaySmall: atLeast(t.displaySmall, sizes.displaySmall),
      headlineLarge: atLeast(t.headlineLarge, sizes.headlineLarge),
      headlineMedium: atLeast(t.headlineMedium, sizes.headlineMedium),
      headlineSmall: atLeast(t.headlineSmall, sizes.headlineSmall),
      titleLarge: atLeast(t.titleLarge, sizes.titleLarge),
      titleMedium: atLeast(t.titleMedium, sizes.titleMedium),
      titleSmall: atLeast(t.titleSmall, sizes.titleSmall),
      bodyLarge: atLeast(t.bodyLarge, sizes.bodyLarge),
      bodyMedium: atLeast(t.bodyMedium, sizes.bodyMedium),
      bodySmall: atLeast(t.bodySmall, sizes.bodySmall),
      labelLarge: atLeast(t.labelLarge, sizes.labelLarge),
      labelMedium: atLeast(t.labelMedium, sizes.labelMedium),
      labelSmall: atLeast(t.labelSmall, sizes.labelSmall),
    );
  }
}
