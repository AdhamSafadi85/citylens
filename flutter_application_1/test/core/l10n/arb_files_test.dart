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

  // אם מוסיפים מחרוזת רק לשפה אחת — הבדיקה נכשלת, ולא מגלים את זה רק במכשיר.
  test('Hebrew and Arabic ARB files have the same keys', () {
    expect(arbKeys(ar), arbKeys(he));
  });

  test('No ARB value is empty', () {
    for (final path in [he, ar]) {
      final json =
          jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;
      for (final key in arbKeys(path)) {
        expect(json[key], isA<String>(), reason: '$path: $key');
        expect((json[key] as String).trim(), isNotEmpty, reason: '$path: $key');
      }
    }
  });
}
