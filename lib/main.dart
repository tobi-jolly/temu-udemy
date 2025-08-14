import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const TemuUdemyApp());
}

class TemuUdemyApp extends StatefulWidget {
  const TemuUdemyApp({super.key});

  @override
  State<TemuUdemyApp> createState() => _TemuUdemyAppState();
}

class _TemuUdemyAppState extends State<TemuUdemyApp> {
  bool _isLoggedIn = false;
  bool _isDarkMode = false;

  void _onLoginSuccess() {
    setState(() => _isLoggedIn = true);
  }

  void _toggleTheme(bool value) {
    setState(() => _isDarkMode = value);
  }

  void _logout() {
    setState(() => _isLoggedIn = false);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Temu Udemy',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: _isLoggedIn
          ? HomeScreen(
              isDarkMode: _isDarkMode,
              onToggleTheme: _toggleTheme,
              onLogout: _logout,
            )
          : LoginScreen(onLoginSuccess: _onLoginSuccess),
    );
  }
}
