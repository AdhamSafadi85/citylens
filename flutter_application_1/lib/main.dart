import 'package:flutter/material.dart';

import 'app.dart';
import 'core/l10n/app_locales.dart';

// ✔ תיקון: נכתב מחדש — קוד הדוגמה (מונה) הוסר. נקודת הכניסה מפעילה רק את CityLensApp.
void main() {
  // ✔ תיקון: ספרות 0–9 גם בערבית, לפני שמשהו מוצג על המסך.
  AppLocales.useWesternDigits();
  runApp(const CityLensApp());
}
