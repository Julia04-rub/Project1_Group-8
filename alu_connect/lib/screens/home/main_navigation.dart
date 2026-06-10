import 'package:flutter/material.dart';
import '../home/home_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const _PlaceholderScreen('Explore'),
    const _PlaceholderScreen('Post'),
    const _PlaceholderScreen('Chats'),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return const HomeScreen();
  }
}

class _PlaceholderScreen extends StatelessWidget {
  final String name;
  const _PlaceholderScreen(this.name);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(name,
          style: const TextStyle(color: AppTheme.textMuted, fontSize: 18)),
    );
  }
}