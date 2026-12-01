import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// מסך זמני עד שיהיה מסך כניסה (S-1). בלי טקסט בכוונה: עוד אין קובצי שפה.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        // אייקון קישוטי בלבד, ולכן מוסתר מקורא המסך.
        child: ExcludeSemantics(
          child: Icon(Icons.location_city, size: 96, color: AppColors.primary),
        ),
      ),
    );
  }
}
