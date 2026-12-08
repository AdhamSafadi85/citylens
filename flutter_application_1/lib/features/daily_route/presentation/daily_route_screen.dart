import 'package:flutter/material.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/widgets/placeholder_body.dart';

/// S-2 מסלול היום (בית של צוות האחזקה). מסך זמני: כותרת וקישורים למסכי הצוות.
class DailyRouteScreen extends StatelessWidget {
  const DailyRouteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.screenDailyRoute)),
      body: PlaceholderBody(
        links: [
          PlaceholderLink(
            label: l10n.screenDriveMode,
            route: AppRoutes.driveMode,
          ),
          PlaceholderLink(
            label: l10n.screenDetections,
            route: AppRoutes.detections,
          ),
          PlaceholderLink(
            label: l10n.screenTaskDetails,
            route: AppRoutes.taskDetails,
          ),
        ],
      ),
    );
  }
}
