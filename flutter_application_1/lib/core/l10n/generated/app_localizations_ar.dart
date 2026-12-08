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

  @override
  String get screenLogin => 'تسجيل الدخول';

  @override
  String get screenDailyRoute => 'مسار اليوم';

  @override
  String get screenDriveMode => 'وضع القيادة';

  @override
  String get screenDetections => 'الأعطال المكتشفة';

  @override
  String get screenTaskDetails => 'تفاصيل المهمة';

  @override
  String get screenNewReport => 'الإبلاغ عن عطل';

  @override
  String get screenMyReports => 'بلاغاتي';

  @override
  String get screenDashboard => 'لوحة التحكم';

  @override
  String get continueButton => 'متابعة';

  @override
  String get pageNotFound => 'الصفحة غير موجودة';

  @override
  String devSignInAs(String role) {
    return 'الدخول بصفة $role (مؤقت)';
  }
}
