import 'package:flutter/material.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/widgets/placeholder_body.dart';

/// S-5 פרטי משימה. מסך זמני: כותרת בלבד.
class TaskDetailsScreen extends StatelessWidget {
  const TaskDetailsScreen({super.key, this.issueId});

  /// מזהה התקלה ב-Firestore. עוד אין תקלות אמיתיות, ולכן כרגע תמיד null (M4).
  final String? issueId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context).screenTaskDetails),
      ),
      body: const PlaceholderBody(),
    );
  }
}
