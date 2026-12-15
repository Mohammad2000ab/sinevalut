import 'package:flutter/material.dart';
import '../theme/cinevault_theme.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Profile', style: TextStyle(fontWeight: FontWeight.w800))),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      const SizedBox(height: 20),
      Center(child: Container(
        width: 100, height: 100,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(colors: [Color(0xFF9B5CFF), Color(0xFFFFC94A)]),
          boxShadow: [BoxShadow(color: CineVaultThemeController.instance.selected.secondary.withValues(alpha: .35), blurRadius: 25)],
        ),
        child: const Icon(Icons.person_rounded, size: 54, color: Colors.white),
      )),
      const SizedBox(height: 14),
      const Center(child: Text('CineVault Member', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900))),
      const Center(child: Text('Your personal entertainment vault',
        style: TextStyle(color: Colors.white54, fontSize: 12))),
      const SizedBox(height: 30),
      _item(Icons.history_rounded, 'Watch History'),
      _item(Icons.download_rounded, 'Downloads'),
      _item(Icons.notifications_none_rounded, 'Notifications'),
      ListTile(
        leading: const Icon(Icons.settings_rounded, color: Color(0xFFFFC94A)),
        title: const Text('Settings'),
        trailing: const Icon(Icons.chevron_right, color: Colors.white38),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const SettingsScreen()),
        ),
      ),
      _item(Icons.help_outline_rounded, 'Help & Support'),
      _item(Icons.info_outline_rounded, 'About CineVault'),
    ]),
  );

  Widget _item(IconData icon, String title) => ListTile(
    leading: Icon(icon, color: CineVaultThemeController.instance.selected.primary),
    title: Text(title),
    trailing: const Icon(Icons.chevron_right, color: Colors.white38),
    onTap: () {},
  );
}
