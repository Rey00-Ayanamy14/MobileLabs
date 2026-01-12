import 'package:flutter/material.dart';
import 'todo_home_screen.dart';

void main() {
  runApp(const TodoApp());
}

class AppColors {
  static const Color background = Color(0xFF0D1F12);
  static const Color cardBg = Color(0xFF142B19);
  static const Color primaryText = Color(0xFFE8F5E9);
  static const Color secondaryText = Color(0xFF4CAF50);
  static const Color accent = Color(0xFF69F0AE);
  static const Color error = Color(0xFFCF6679);
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        useMaterial3: true,
        fontFamily: 'Courier',
      ),
      home: const TodoHomeScreen(),
    );
  }
}
