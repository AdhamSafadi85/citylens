import 'package:flutter/material.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/widgets/placeholder_body.dart';

/// S-4 תקלות שזוהו. מסך זמני: כותרת בלבד.
class DetectionsScreen extends StatelessWidget {
  const DetectionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context).screenDetections),
      ),
      body: const PlaceholderBody(),
    );
  }
}
