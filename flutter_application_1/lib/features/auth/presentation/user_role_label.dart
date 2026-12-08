import '../../../core/l10n/generated/app_localizations.dart';
import '../domain/user_role.dart';

/// שם התפקיד בשפת הממשק. ה-switch מחייב טיפול בכל תפקיד: תפקיד חדש בלי שם = שגיאת קומפילציה.
extension UserRoleLabel on UserRole {
  String label(AppLocalizations l10n) => switch (this) {
    UserRole.resident => l10n.roleResident,
    UserRole.crew => l10n.roleCrew,
    UserRole.manager => l10n.roleManager,
  };
}
