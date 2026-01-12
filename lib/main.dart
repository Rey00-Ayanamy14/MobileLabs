import 'package:flutter/material.dart';
import 'converter_home_screen.dart';

class AppColors {
  static const Color background = Color(0xFF0D1F12);
  static const Color displayBg = Color(0xFF142B19);
  static const Color primaryText = Color(0xFFE8F5E9);
  static const Color secondaryText = Color(0xFF4CAF50);
  static const Color accent = Color(0xFF69F0AE);
  static const Color btnNormal = Color(0xFF1B5E20);
  static const Color btnFunction = Color(0xFF2E7D32);
}

void main() => runApp(const ConverterApp());

class ConverterApp extends StatelessWidget {
  const ConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        fontFamily: 'Courier',
      ),
      home: const ConverterHomeScreen(),
    );
  }
}
