// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'CityLens AI';

  @override
  String get chooseLanguage => 'Choose language';

  @override
  String get languageHebrew => 'עברית';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get roleResident => 'Resident';

  @override
  String get roleCrew => 'Maintenance crew';

  @override
  String get roleManager => 'Manager';

  @override
  String get screenLogin => 'Sign in';

  @override
  String get screenDailyRoute => 'Today\'s route';

  @override
  String get screenDriveMode => 'Drive mode';

  @override
  String get screenDetections => 'Detected issues';

  @override
  String get screenTaskDetails => 'Task details';

  @override
  String get screenNewReport => 'Report an issue';

  @override
  String get screenMyReports => 'My reports';

  @override
  String get screenDashboard => 'Dashboard';

  @override
  String get continueButton => 'Continue';

  @override
  String get pageNotFound => 'Page not found';

  @override
  String devSignInAs(String role) {
    return 'Sign in as $role (temporary)';
  }
}
