import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:citylens/core/theme/app_colors.dart';
import 'package:citylens/core/theme/app_theme.dart';

/// יחס ניגודיות לפי WCAG 2.x.
double contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final hi = la > lb ? la : lb;
  final lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

void main() {
  // שומר על NFR-10: אם מישהו ישנה צבע ב-AppColors לצבע עם ניגודיות נמוכה — הבדיקה תיכשל.
  group('Color pairs meet 4.5:1 contrast (NFR-10)', () {
    final pairs = <String, (Color, Color)>{
      'onPrimary / primary': (AppColors.onPrimary, AppColors.primary),
      'onAccent / accent': (AppColors.onAccent, AppColors.accent),
      'text / background': (AppColors.text, AppColors.background),
      'text / surface': (AppColors.text, AppColors.surface),
      'textSecondary / background': (
        AppColors.textSecondary,
        AppColors.background,
      ),
      'textSecondary / surface': (AppColors.textSecondary, AppColors.surface),
      'error / background': (AppColors.error, AppColors.background),
      'onError / error': (AppColors.onError, AppColors.error),
      'onStatus / received': (AppColors.onStatus, AppColors.statusReceived),
      'onStatus / planned': (AppColors.onStatus, AppColors.statusPlanned),
      'onStatus / fixed': (AppColors.onStatus, AppColors.statusFixed),
      'severity 1': (AppColors.onSeverityLight, AppColors.severity1),
      'severity 2': (AppColors.onSeverityLight, AppColors.severity2),
      'severity 3': (AppColors.onSeverityLight, AppColors.severity3),
      'severity 4': (AppColors.onSeverityDark, AppColors.severity4),
      'severity 5': (AppColors.onSeverityDark, AppColors.severity5),
      'drive text': (AppColors.driveText, AppColors.driveBackground),
      'drive secondary text': (
        AppColors.driveTextSecondary,
        AppColors.driveBackground,
      ),
      'drive accent': (AppColors.accent, AppColors.driveBackground),
    };
    pairs.forEach((name, pair) {
      test(
        name,
        () => expect(contrast(pair.$1, pair.$2), greaterThanOrEqualTo(4.5)),
      );
    });
  });

  test('Every text style is at least 16 (NFR-10)', () {
    final t = AppTheme.light().textTheme;
    final styles = [
      t.displayLarge,
      t.displayMedium,
      t.displaySmall,
      t.headlineLarge,
      t.headlineMedium,
      t.headlineSmall,
      t.titleLarge,
      t.titleMedium,
      t.titleSmall,
      t.bodyLarge,
      t.bodyMedium,
      t.bodySmall,
      t.labelLarge,
      t.labelMedium,
      t.labelSmall,
    ];
    for (final s in styles) {
      expect(s!.fontSize, greaterThanOrEqualTo(AppTheme.minFontSize));
    }
  });

  test('Buttons are at least 48x48 (NFR-10)', () {
    final theme = AppTheme.light();
    final min = theme.filledButtonTheme.style!.minimumSize!.resolve({})!;
    expect(min.width, greaterThanOrEqualTo(48));
    expect(min.height, greaterThanOrEqualTo(48));
  });
}
