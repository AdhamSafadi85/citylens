/// תפקיד המשתמש. השם של כל ערך זהה למחרוזת שנשמרת ב-Firestore (users/{uid}.role).
enum UserRole {
  resident,
  crew,
  manager;

  /// ממיר את הערך מ-Firestore. ערך חסר או לא מוכר → null (לא מנחשים תפקיד).
  static UserRole? fromString(String? value) =>
      value == null ? null : UserRole.values.asNameMap()[value];
}
