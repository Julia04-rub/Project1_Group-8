import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../communities/communities_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // Top row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Good morning 👋',
                          style: TextStyle(
                              color: AppTheme.textMuted, fontSize: 14)),
                      SizedBox(height: 2),
                      Text('Welcome back',
                          style: TextStyle(
                              color: AppTheme.textLight,
                              fontSize: 22,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: AppTheme.primary,
                    child: const Text('AL',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            fontSize: 14)),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Banner card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFFC107), Color(0xFFFF8F00)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Welcome to ALU Connect',
                        style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 16)),
                    SizedBox(height: 6),
                    Text(
                        'Connect with students, join communities,\nand explore events on campus.',
                        style:
                            TextStyle(color: Colors.black87, fontSize: 13)),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Quick actions
              const Text('Quick Actions',
                  style: TextStyle(
                      color: AppTheme.textLight,
                      fontSize: 16,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _quickAction(Icons.event, 'Events'),
                  _quickAction(Icons.group, 'Communities', onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const CommunitiesScreen()),
                    );
                  }),
                  _quickAction(Icons.chat_bubble_outline, 'Chats'),
                  _quickAction(Icons.person_add_outlined, 'Connect'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _quickAction(IconData icon, String label, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: AppTheme.primary, size: 24),
          ),
          const SizedBox(height: 6),
          Text(label,
              style:
                  const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
        ],
      ),
    );
  }
}