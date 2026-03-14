import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'app.dart';

void main() {
  // Required for Riverpod to manage state across the widget tree
  runApp(const ProviderScope(child: InstagramCloneApp()));
}

class InstagramCloneApp extends StatelessWidget {
  const InstagramCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Instagram Clone',
      debugShowCheckedModeBanner: false,

      // Applying the centralized theme with Gabarito and Roboto pairing
      theme: AppTheme.lightTheme,

      // The main navigation shell
      home: const MainAppShell(),
    );
  }
}
