import 'package:flutter/material.dart';
import 'package:bmi_calculator/input_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI Calculator',
      theme: ThemeData(
        // brightness: Brightness.dark,
        primaryColor: Color(0xFF00203f),
        scaffoldBackgroundColor: Color(0xFF00203f),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF00203f),
          foregroundColor: Color(0xFFE6E9EC),
        ),
        textTheme: TextTheme(
          bodyLarge: TextStyle(
            color: Color(0xFFE6E9EC),
            decoration: TextDecoration.none,
          ),
          bodyMedium: TextStyle(
            color: Color(0xFFE6E9EC),
            decoration: TextDecoration.none,
          ),
        ),
      ),
      home: InputScreen());
  }
}
