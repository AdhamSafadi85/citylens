import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import 'package:citylens/core/l10n/app_locales.dart';
import 'package:citylens/core/l10n/generated/app_localizations.dart';

/// ספרות ערביות-הודיות (٠–٩) ופרסיות (۰–۹). אסור שיופיעו.
final easternDigits = RegExp('[٠-٩۰-۹]');

void main() {
  // ✔ תיקון: נוספה אנגלית. עברית ראשונה = ברירת המחדל.
  test('Supported locales are exactly Hebrew, Arabic and English', () {
    expect(AppLocales.supported, [
      AppLocales.hebrew,
      AppLocales.arabic,
      AppLocales.english,
    ]);
    expect(
      AppLocalizations.supportedLocales.toSet(),
      AppLocales.supported.toSet(),
    );
  });

  // ✔ תיקון: "مواطن" במקום "مُبلِّغ" — הבדיקה עכשיו על שלושת שמות התפקידים בערבית.
  test('Arabic role names', () async {
    final ar = await AppLocalizations.delegate.load(AppLocales.arabic);
    expect(ar.roleResident, 'مواطن');
    expect(ar.roleCrew, 'طاقم الصيانة');
    expect(ar.roleManager, 'مدير');
  });

  group('Western digits (0-9) in Arabic', () {
    setUpAll(() async {
      await initializeDateFormatting('ar');
      AppLocales.useWesternDigits();
    });

    test('numbers', () {
      final text = NumberFormat.decimalPattern('ar').format(1234567);
      expect(text, isNot(contains(easternDigits)));
      expect(text, contains('1'));
    });

    test('dates', () {
      final text = DateFormat.yMd('ar').format(DateTime(2026, 12, 8));
      expect(text, isNot(contains(easternDigits)));
      expect(text, contains('2026'));
    });
  });
}
