import 'package:flutter/material.dart';

class ProfileTab extends StatelessWidget {
  final bool isDarkMode;
  final void Function(bool) onToggleTheme;
  final VoidCallback onLogout;

  const ProfileTab({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ListTile(
          leading: const CircleAvatar(child: Icon(Icons.person)),
          title: const Text('Your Profile'),
          subtitle: const Text('Student'),
        ),
        const Divider(),
        SwitchListTile(
          value: isDarkMode,
          onChanged: onToggleTheme,
          title: const Text('Dark Mode'),
        ),
        const SizedBox(height: 8),
        FilledButton.tonalIcon(
          onPressed: onLogout,
          icon: const Icon(Icons.logout),
          label: const Text('Logout'),
        ),
      ],
    );
  }
}
