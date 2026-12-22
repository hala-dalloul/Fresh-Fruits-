import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fresh_fruits_assignment/constants/app_theme.dart';
import 'package:fresh_fruits_assignment/screens/home_screen.dart';
import 'package:fresh_fruits_assignment/screens/splash_screen.dart';
import 'package:fresh_fruits_assignment/view_models/init_gitit.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp
  ]).then((_){
    setUpLocator();
    runApp(const MyApp());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:  HomeScreen(),
      theme: AppTheme.light_theme,
      debugShowCheckedModeBanner: false,
    );
  }
}
