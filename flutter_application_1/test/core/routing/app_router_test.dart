import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:citylens/app.dart';
import 'package:citylens/core/routing/app_routes.dart';
import 'package:citylens/core/routing/not_found_screen.dart';
import 'package:citylens/features/auth/domain/user_role.dart';
import 'package:citylens/features/auth/presentation/login_screen.dart';
import 'package:citylens/features/daily_route/presentation/daily_route_screen.dart';
import 'package:citylens/features/daily_route/presentation/task_details_screen.dart';
import 'package:citylens/features/dashboard/presentation/dashboard_screen.dart';
import 'package:citylens/features/drive/presentation/detections_screen.dart';
import 'package:citylens/features/drive/presentation/drive_mode_screen.dart';
import 'package:citylens/features/reports/presentation/my_reports_screen.dart';
import 'package:citylens/features/reports/presentation/new_report_screen.dart';

/// מפעיל את האפליקציה ומנווט לנתיב, כמו ש-Navigator.pushNamed עושה במסך.
Future<void> openRoute(
  WidgetTester tester,
  String name, {
  Object? arguments,
}) async {
  await tester.pumpWidget(const CityLensApp());
  tester
      .state<NavigatorState>(find.byType(Navigator))
      .pushNamed(name, arguments: arguments);
  await tester.pumpAndSettle();
}

void main() {
  group('Every route opens its screen', () {
    final expected = <String, Type>{
      AppRoutes.login: LoginScreen,
      AppRoutes.dailyRoute: DailyRouteScreen,
      AppRoutes.driveMode: DriveModeScreen,
      AppRoutes.detections: DetectionsScreen,
      AppRoutes.taskDetails: TaskDetailsScreen,
      AppRoutes.newReport: NewReportScreen,
      AppRoutes.myReports: MyReportsScreen,
      AppRoutes.dashboard: DashboardScreen,
    };

    test('the table covers every route in AppRoutes.all', () {
      expect(expected.keys.toSet(), AppRoutes.all.toSet());
    });

    expected.forEach((route, screen) {
      testWidgets('$route → $screen', (tester) async {
        await openRoute(tester, route);
        expect(find.byType(screen), findsOneWidget);
      });
    });
  });

  testWidgets('Unknown route shows the not-found screen', (tester) async {
    await openRoute(tester, '/no-such-screen');
    expect(find.byType(NotFoundScreen), findsOneWidget);
  });

  group('Task details argument', () {
    TaskDetailsScreen screen(WidgetTester tester) =>
        tester.widget<TaskDetailsScreen>(find.byType(TaskDetailsScreen));

    testWidgets('a String issueId is passed on', (tester) async {
      await openRoute(tester, AppRoutes.taskDetails, arguments: 'abc123');
      expect(screen(tester).issueId, 'abc123');
    });

    testWidgets('no argument → null, no crash', (tester) async {
      await openRoute(tester, AppRoutes.taskDetails);
      expect(screen(tester).issueId, isNull);
    });

    testWidgets('wrong argument type → null, no crash', (tester) async {
      await openRoute(tester, AppRoutes.taskDetails, arguments: 42);
      expect(screen(tester).issueId, isNull);
    });
  });

  test('homeFor sends each role to its home screen', () {
    expect(AppRoutes.homeFor(UserRole.resident), AppRoutes.myReports);
    expect(AppRoutes.homeFor(UserRole.crew), AppRoutes.dailyRoute);
    expect(AppRoutes.homeFor(UserRole.manager), AppRoutes.dashboard);
  });
}
