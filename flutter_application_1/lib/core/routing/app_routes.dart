import '../../features/auth/domain/user_role.dart';

/// שמות הנתיבים במקום אחד, כדי שלא תהיה מחרוזת עם שגיאת כתיב בתוך מסך.
abstract final class AppRoutes {
  static const login = '/login'; // S-1
  static const dailyRoute = '/daily-route'; // S-2
  static const driveMode = '/drive-mode'; // S-3
  static const detections = '/detections'; // S-4
  static const taskDetails = '/task-details'; // S-5 (ארגומנט: issueId)
  static const newReport = '/new-report'; // S-6
  static const myReports = '/my-reports'; // S-7
  static const dashboard = '/dashboard'; // S-8

  static const all = [
    login,
    dailyRoute,
    driveMode,
    detections,
    taskDetails,
    newReport,
    myReports,
    dashboard,
  ];

  /// מסך הבית של כל תפקיד. אחרי הכניסה מנווטים לכאן ומוחקים את המסכים שלפניו.
  static String homeFor(UserRole role) => switch (role) {
    UserRole.resident => myReports,
    UserRole.crew => dailyRoute,
    UserRole.manager => dashboard,
  };
}
