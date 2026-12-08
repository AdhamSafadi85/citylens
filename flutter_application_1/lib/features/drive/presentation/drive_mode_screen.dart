import 'package:flutter/material.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/widgets/placeholder_body.dart';

/// S-3 מצב נסיעה. מסך זמני: כותרת בלבד.
class DriveModeScreen extends StatelessWidget {
  const DriveModeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context).screenDriveMode)),
      body: const PlaceholderBody(),
    );
  }
}
