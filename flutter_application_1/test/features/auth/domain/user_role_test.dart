import 'package:flutter_test/flutter_test.dart';

import 'package:citylens/features/auth/domain/user_role.dart';

void main() {
  test('fromString reads the three Firestore values', () {
    expect(UserRole.fromString('resident'), UserRole.resident);
    expect(UserRole.fromString('crew'), UserRole.crew);
    expect(UserRole.fromString('manager'), UserRole.manager);
  });

  test('fromString returns null for missing or unknown values', () {
    expect(UserRole.fromString(null), isNull);
    expect(UserRole.fromString(''), isNull);
    expect(UserRole.fromString('admin'), isNull);
    // רישיות שונה = ערך לא תקין. ב-Firestore נשמרות אותיות קטנות בלבד.
    expect(UserRole.fromString('Crew'), isNull);
  });
}
