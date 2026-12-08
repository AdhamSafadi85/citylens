// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get appTitle => 'CityLens AI';

  @override
  String get chooseLanguage => 'בחירת שפה';

  @override
  String get languageHebrew => 'עברית';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get roleResident => 'תושב';

  @override
  String get roleCrew => 'צוות אחזקה';

  @override
  String get roleManager => 'מנהל';

  @override
  String get screenLogin => 'כניסה';

  @override
  String get screenDailyRoute => 'מסלול היום';

  @override
  String get screenDriveMode => 'מצב נסיעה';

  @override
  String get screenDetections => 'תקלות שזוהו';

  @override
  String get screenTaskDetails => 'פרטי משימה';

  @override
  String get screenNewReport => 'דיווח על תקלה';

  @override
  String get screenMyReports => 'הדיווחים שלי';

  @override
  String get screenDashboard => 'לוח בקרה';

  @override
  String get continueButton => 'המשך';

  @override
  String get pageNotFound => 'המסך לא נמצא';

  @override
  String devSignInAs(String role) {
    return 'כניסה כ$role (זמני)';
  }
}
