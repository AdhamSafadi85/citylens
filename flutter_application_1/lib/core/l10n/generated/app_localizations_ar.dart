// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'CityLens AI';

  @override
  String get chooseLanguage => 'اختيار اللغة';

  @override
  String get languageHebrew => 'עברית';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get roleResident => 'مواطن';

  @override
  String get roleCrew => 'طاقم الصيانة';

  @override
  String get roleManager => 'مدير';
}
