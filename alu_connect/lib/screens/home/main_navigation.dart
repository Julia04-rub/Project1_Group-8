import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class MainNavigation extends StatelessWidget {
  const MainNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: const Center(
        child: Text(
          'Home — Coming Next',
          style: TextStyle(color: AppTheme.textLight),
        ),
      ),
    );
  }
}