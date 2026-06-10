import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../auth/login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Top bar
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text('Profile',
                        style: TextStyle(
                            color: AppTheme.textLight,
                            fontSize: 20,
                            fontWeight: FontWeight.bold)),
                    Icon(Icons.settings_outlined,
                        color: AppTheme.textMuted),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              // Avatar
              CircleAvatar(
                radius: 44,
                backgroundColor: AppTheme.primary,
                child: const Text('AL',
                    style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.black)),
              ),
              const SizedBox(height: 12),
              const Text('ALU Student',
                  style: TextStyle(
                      color: AppTheme.textLight,
                      fontSize: 20,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('Kigali Campus',
                    style: TextStyle(
                        color: AppTheme.primary, fontSize: 13)),
              ),

              // Stats
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  decoration: BoxDecoration(
                    color: AppTheme.surface,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _stat('12', 'Events'),
                      Container(
                          width: 1, height: 40, color: Colors.white12),
                      _stat('5', 'Communities'),
                      Container(
                          width: 1, height: 40, color: Colors.white12),
                      _stat('48', 'Connections'),
                    ],
                  ),
                ),
              ),

              // Menu
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppTheme.surface,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      _menuItem(Icons.article_outlined, 'My Posts'),
                      _divider(),
                      _menuItem(Icons.bookmark_outline, 'Saved'),
                      _divider(),
                      _menuItem(
                          Icons.notifications_outlined, 'Notifications'),
                      _divider(),
                      _menuItem(Icons.settings_outlined, 'Settings'),
                      _divider(),
                      _menuItem(Icons.help_outline, 'Help'),
                    ],
                  ),
                ),
              ),

              // Logout
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const LoginScreen()),
                        (route) => false,
                      );
                    },
                    icon: const Icon(Icons.logout,
                        color: Colors.redAccent),
                    label: const Text('Log Out',
                        style: TextStyle(color: Colors.redAccent)),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.redAccent),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stat(String value, String label) {
    return Column(
      children: [
        Text(value,
            style: const TextStyle(
                color: AppTheme.textLight,
                fontSize: 22,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(label,
            style: const TextStyle(
                color: AppTheme.textMuted, fontSize: 12)),
      ],
    );
  }

  Widget _menuItem(IconData icon, String label) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.primary, size: 22),
      title: Text(label,
          style: const TextStyle(
              color: AppTheme.textLight, fontSize: 15)),
      trailing: const Icon(Icons.chevron_right,
          color: Colors.white24, size: 20),
      onTap: () {},
    );
  }

  Widget _divider() {
    return const Divider(
        height: 1, color: Colors.white10, indent: 52);
  }
}