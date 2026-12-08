import 'package:flutter/material.dart';

import '../../features/auth/presentation/login_screen.dart';
import '../../features/daily_route/presentation/daily_route_screen.dart';
import '../../features/daily_route/presentation/task_details_screen.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/drive/presentation/detections_screen.dart';
import '../../features/drive/presentation/drive_mode_screen.dart';
import '../../features/reports/presentation/my_reports_screen.dart';
import '../../features/reports/presentation/new_report_screen.dart';
import 'app_routes.dart';
import 'not_found_screen.dart';

/// ממיר שם נתיב למסך. MaterialApp קורא לזה בכל Navigator.pushNamed.
abstract final class AppRouter {
  static Route<void> onGenerateRoute(RouteSettings settings) {
    final page = switch (settings.name) {
      AppRoutes.login => const LoginScreen(),
      AppRoutes.dailyRoute => const DailyRouteScreen(),
      AppRoutes.driveMode => const DriveModeScreen(),
      AppRoutes.detections => const DetectionsScreen(),
      // מקבל issueId רק אם הוא באמת String; כל דבר אחר → null, בלי קריסה.
      AppRoutes.taskDetails => TaskDetailsScreen(
        issueId: switch (settings.arguments) {
          final String id => id,
          _ => null,
        },
      ),
      AppRoutes.newReport => const NewReportScreen(),
      AppRoutes.myReports => const MyReportsScreen(),
      AppRoutes.dashboard => const DashboardScreen(),
      _ => const NotFoundScreen(),
    };
    // settings נשמר בנתיב, כדי שאפשר יהיה לדעת איזה מסך פתוח (שימושי בבדיקות).
    return MaterialPageRoute<void>(settings: settings, builder: (_) => page);
  }
}
