import 'package:flutter/material.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/widgets/placeholder_body.dart';

/// S-6 דיווח תושב. מסך זמני: כותרת בלבד.
class NewReportScreen extends StatelessWidget {
  const NewReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context).screenNewReport)),
      body: const PlaceholderBody(),
    );
  }
}
