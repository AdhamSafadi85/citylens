import 'package:flutter/material.dart';

/// קישור ממסך זמני למסך אחר.
class PlaceholderLink {
  const PlaceholderLink({required this.label, required this.route});

  final String label;
  final String route;
}

/// גוף משותף למסכים הזמניים: רק כפתורים למסכים הבאים בזרימה.
/// יוחלף בתוכן האמיתי של כל מסך בצעדים הבאים.
class PlaceholderBody extends StatelessWidget {
  const PlaceholderBody({super.key, this.links = const []});

  final List<PlaceholderLink> links;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        for (final link in links)
          Padding(
            padding: const EdgeInsetsDirectional.only(bottom: 12),
            child: OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, link.route),
              child: Text(link.label),
            ),
          ),
      ],
    );
  }
}
