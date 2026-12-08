import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/routing/app_routes.dart';
import '../domain/user_role.dart';
import 'user_role_label.dart';

/// S-1 כניסה. מסך זמני: כותרת, ובגרסת debug בלבד — כפתורי כניסה זמניים לפי תפקיד.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.screenLogin)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          // TODO: remove when Firebase Auth is added — כניסה אמיתית תקרא את התפקיד מ-users/{uid}.
          // kDebugMode הוא קבוע: בגרסת release הקוד הזה לא נכנס לאפליקציה בכלל.
          if (kDebugMode)
            for (final role in UserRole.values)
              Padding(
                padding: const EdgeInsetsDirectional.only(bottom: 12),
                child: OutlinedButton(
                  onPressed: () => _signInAs(context, role),
                  child: Text(l10n.devSignInAs(role.label(l10n))),
                ),
              ),
        ],
      ),
    );
  }

  /// אותו מעבר שיקרה אחרי כניסה אמיתית: למסך הבית של התפקיד, בלי אפשרות "חזרה" לכניסה.
  void _signInAs(BuildContext context, UserRole role) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.homeFor(role),
      (_) => false,
    );
  }
}
