import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/details_screen.dart';
import 'screens/settings_screen.dart';

/// ---------------------------------------------------------------
/// main.dart — Entry point for the TaskFlow app.
/// Configures MaterialApp with the custom theme and named routes.
/// ---------------------------------------------------------------
void main() {
  runApp(const TaskFlowApp());
}

class TaskFlowApp extends StatelessWidget {
  const TaskFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // App metadata
      title: 'TaskFlow',
      debugShowCheckedModeBanner: false,

      // Apply the custom teal theme
      theme: AppTheme.lightTheme,

      // Start with the splash screen
      initialRoute: '/splash',

      // Named routes for easy navigation between screens
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
        '/details': (context) => const DetailsScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
    );
  }
}
