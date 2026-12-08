import 'package:flutter/material.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/widgets/placeholder_body.dart';

/// S-7 הדיווחים שלי (בית של התושב). מסך זמני: כותרת וקישור לדיווח חדש.
class MyReportsScreen extends StatelessWidget {
  const MyReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.screenMyReports)),
      body: PlaceholderBody(
        links: [
          PlaceholderLink(
            label: l10n.screenNewReport,
            route: AppRoutes.newReport,
          ),
        ],
      ),
    );
  }
}
