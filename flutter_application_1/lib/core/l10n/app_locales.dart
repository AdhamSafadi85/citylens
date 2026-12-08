import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

/// השפות הנתמכות באפליקציה, ותיקון הספרות לערבית.
abstract final class AppLocales {
  static const hebrew = Locale('he');
  static const arabic = Locale('ar');
  // ✔ תיקון: אנגלית כשפה שלישית (LTR).
  static const english = Locale('en');

  /// הסדר קובע: הראשונה היא ברירת המחדל אם שפת המכשיר אינה עברית, ערבית או אנגלית.
  // ✔ תיקון: נוספה אנגלית. עברית נשארת ראשונה, כלומר ברירת המחדל.
  static const supported = [hebrew, arabic, english];

  // ✔ תיקון: "בכל השפות" במקום "בשתי השפות" (באנגלית אלה ממילא הספרות).
  /// ספרות מערביות (0–9) בכל השפות, כמו שהוחלט.
  /// בגרסת intl הנוכחית 'ar' כבר מציג 0–9, אבל יש לוקאלים ערביים עם ספרות
  /// ערביות-הודיות (٠١٢). הקריאה הזו קובעת זאת במפורש לתאריכים, כדי שעדכון של
  /// intl לא ישנה את ההחלטה בשקט. הבדיקות ב-test/core/l10n שומרות על זה.
  static void useWesternDigits() {
    DateFormat.useNativeDigitsByDefaultFor(arabic.languageCode, false);
  }
}
