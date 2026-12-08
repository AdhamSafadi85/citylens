import 'package:flutter/material.dart';

import '../../../core/l10n/app_locales.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';

/// מסך פתיחה: שם האפליקציה, בחירת שפה ומעבר למסך הכניסה (S-1).
// ✔ תיקון: נוספו שם האפליקציה ובוחר שפה (זמנית כאן; יעבור להגדרות בהמשך).
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key, required this.onLocaleChanged});

  /// המסך לא מחזיק את השפה בעצמו: הוא רק מדווח לשורש האפליקציה מה נבחר.
  final ValueChanged<Locale> onLocaleChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final current = Localizations.localeOf(context);
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // אייקון קישוטי בלבד, ולכן מוסתר מקורא המסך.
                const ExcludeSemantics(
                  child: Icon(
                    Icons.location_city,
                    size: 96,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 16),
                Text(l10n.appTitle, style: theme.textTheme.headlineMedium),
                const SizedBox(height: 48),
                Text(l10n.chooseLanguage, style: theme.textTheme.titleMedium),
                const SizedBox(height: 12),
                SegmentedButton<Locale>(
                  // בלי אייקון וי: הצבע מסמן את הנבחר, והרוחב לא קופץ.
                  // כל מקטע כבר חשוף לקורא המסך ככפתור עם מצב "נבחר".
                  showSelectedIcon: false,
                  style: const ButtonStyle(
                    minimumSize: WidgetStatePropertyAll(
                      Size(AppTheme.minTapSize, AppTheme.minTapSize),
                    ),
                  ),
                  segments: [
                    ButtonSegment(
                      value: AppLocales.hebrew,
                      label: Text(l10n.languageHebrew),
                    ),
                    ButtonSegment(
                      value: AppLocales.arabic,
                      label: Text(l10n.languageArabic),
                    ),
                    // ✔ תיקון: כפתור שלישי לאנגלית.
                    ButtonSegment(
                      value: AppLocales.english,
                      label: Text(l10n.languageEnglish),
                    ),
                  ],
                  selected: {Locale(current.languageCode)},
                  onSelectionChanged: (s) => onLocaleChanged(s.first),
                ),
                // ✔ תיקון: מעבר למסך הכניסה. push רגיל, כדי שאפשר לחזור ולהחליף שפה.
                const SizedBox(height: 48),
                FilledButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.login),
                  child: Text(l10n.continueButton),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
