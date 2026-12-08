import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/l10n/app_locales.dart';
import 'core/l10n/generated/app_localizations.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/splash_screen.dart';

/// שורש האפליקציה: שפה, theme וניתוב.
// ✔ תיקון: StatefulWidget עם ValueNotifier לשפה שנבחרה, ותמיכה בעברית ובערבית.
class CityLensApp extends StatefulWidget {
  const CityLensApp({super.key});

  @override
  State<CityLensApp> createState() => _CityLensAppState();
}

class _CityLensAppState extends State<CityLensApp> {
  /// null = לפי שפת המכשיר. לא נשמר בין הפעלות (אחרי הכניסה יישמר ב-Firestore).
  final _locale = ValueNotifier<Locale?>(null);

  @override
  void dispose() {
    _locale.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // רק MaterialApp נבנה מחדש כשהשפה מתחלפת.
    return ValueListenableBuilder<Locale?>(
      valueListenable: _locale,
      builder: (context, locale, _) => MaterialApp(
        onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
        theme: AppTheme.light(),
        locale: locale,
        supportedLocales: AppLocales.supported,
        // גם המחרוזות של רכיבי Material (למשל "חזרה") וגם כיוון הכתיבה מגיעים מכאן.
        // ✔ תיקון: RTL לעברית וערבית, LTR לאנגלית — לפי השפה, בלי קוד נוסף.
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: SplashScreen(onLocaleChanged: (l) => _locale.value = l),
        // ✔ תיקון: כל שאר המסכים נפתחים לפי שם נתיב (lib/core/routing/).
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );
  }
}
