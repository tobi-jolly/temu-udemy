import 'package:flutter/material.dart';

class DashboardTab extends StatelessWidget {
  final VoidCallback onGoToCourses;
  const DashboardTab({super.key, required this.onGoToCourses});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Welcome 👋', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text(
          'Browse curated courses. Tap below to get started.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: onGoToCourses,
          icon: const Icon(Icons.play_circle),
          label: const Text('View Courses'),
        ),
      ],
    );
  }
}
