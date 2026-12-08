import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

/// השפות הנתמכות באפליקציה, ותיקון הספרות לערבית.
abstract final class AppLocales {
  static const hebrew = Locale('he');
  static const arabic = Locale('ar');

  /// הסדר קובע: הראשונה היא ברירת המחדל אם שפת המכשיר אינה עברית או ערבית.
  static const supported = [hebrew, arabic];

  /// ספרות מערביות (0–9) בשתי השפות, כמו שהוחלט.
  /// בגרסת intl הנוכחית 'ar' כבר מציג 0–9, אבל יש לוקאלים ערביים עם ספרות
  /// ערביות-הודיות (٠١٢). הקריאה הזו קובעת זאת במפורש לתאריכים, כדי שעדכון של
  /// intl לא ישנה את ההחלטה בשקט. הבדיקות ב-test/core/l10n שומרות על זה.
  static void useWesternDigits() {
    DateFormat.useNativeDigitsByDefaultFor(arabic.languageCode, false);
  }
}
