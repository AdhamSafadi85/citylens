import 'package:flutter/material.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/widgets/placeholder_body.dart';

/// S-8 לוח בקרה (בית של המנהל). מסך זמני: כותרת בלבד.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context).screenDashboard)),
      body: const PlaceholderBody(),
    );
  }
}
