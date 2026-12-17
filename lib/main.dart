import 'package:flutter/material.dart';
import 'package:fresh_fruits_assignment/constants/app_theme.dart';
import 'package:fresh_fruits_assignment/screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:  SplashScreen(),
      theme: AppTheme.light_theme,
      debugShowCheckedModeBanner: false,
    );
  }
}
