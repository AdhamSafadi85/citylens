import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';

/// מוצג כשמנווטים לנתיב שלא קיים, במקום שהאפליקציה תקרוס.
class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context).pageNotFound)),
    );
  }
}
