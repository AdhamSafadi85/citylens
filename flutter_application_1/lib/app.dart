import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/auth/presentation/splash_screen.dart';

/// שורש האפליקציה. שפות (צעד 3) וניתוב (צעד 4) יתווספו כאן.
class CityLensApp extends StatelessWidget {
  const CityLensApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(theme: AppTheme.light(), home: const SplashScreen());
  }
}
