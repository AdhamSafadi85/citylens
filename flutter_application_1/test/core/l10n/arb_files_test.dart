import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// המפתחות של קובץ ARB, בלי מטא-דאטה (מפתחות שמתחילים ב-@).
Set<String> arbKeys(String path) {
  final json =
      jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;
  return json.keys.where((k) => !k.startsWith('@')).toSet();
}

void main() {
  const he = 'lib/core/l10n/app_he.arb';
  const ar = 'lib/core/l10n/app_ar.arb';
  // ✔ תיקון: גם קובץ האנגלית נבדק.
  const en = 'lib/core/l10n/app_en.arb';

  // אם מוסיפים מחרוזת רק לשפה אחת — הבדיקה נכשלת, ולא מגלים את זה רק במכשיר.
  test('Arabic and English ARB files have the same keys as Hebrew', () {
    expect(arbKeys(ar), arbKeys(he));
    expect(arbKeys(en), arbKeys(he));
  });

  test('No ARB value is empty', () {
    for (final path in [he, ar, en]) {
      final json =
          jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;
      for (final key in arbKeys(path)) {
        expect(json[key], isA<String>(), reason: '$path: $key');
        expect((json[key] as String).trim(), isNotEmpty, reason: '$path: $key');
      }
    }
  });
}
