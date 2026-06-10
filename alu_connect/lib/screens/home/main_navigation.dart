import 'package:flutter/material.dart';
import 'home_screen.dart';

// navigation is handled inside HomeScreen now
class MainNavigation extends StatelessWidget {
  const MainNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return const HomeScreen();
  }
}
