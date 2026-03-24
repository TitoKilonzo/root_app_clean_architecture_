import 'package:flutter/material.dart';
import '../screens/auth/login.dart';
import '../screens/auth/signup.dart';
import '../screens/home/home_screen.dart';
import '../screens/settings/settings_screen.dart';

class AppRouter {
  static const String login    = '/login';
  static const String signup   = '/signup';
  static const String home     = '/home';
  static const String settings = '/settings';

  static Route<dynamic> onGenerateRoute(RouteSettings s) {
    switch (s.name) {
      case login:    return MaterialPageRoute(builder: (_) => const LoginScreen());
      case signup:   return MaterialPageRoute(builder: (_) => const SignupScreen());
      case home:     return MaterialPageRoute(builder: (_) => const HomeScreen());
      case settings: return MaterialPageRoute(builder: (_) => const SettingsScreen());
      default:       return MaterialPageRoute(
        builder: (_) => const Scaffold(body: Center(child: Text('404 – Route not found'))),
      );
    }
  }
}
