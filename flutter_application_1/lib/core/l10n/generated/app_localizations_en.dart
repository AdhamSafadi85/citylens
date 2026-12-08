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
}
