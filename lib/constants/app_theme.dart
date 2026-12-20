import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary_color = Color(0xffFEC54B);
  static const Color secondary_color = Color(0xff12B76A);
  static const Color background = Color(0xffF2F2F2);

  static const Color main_icon_tent = Color(0xffE67F1E);
  static const Color secoundary_icon_tent = Color(0xff7A1E76);

  static const Color main_input_border = Color(0xFFBDBDBD);
  static const Color secoundary_input_border = Color(0xffE67F1E);

  static final ThemeData light_theme = ThemeData.light().copyWith(
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      elevation: 1,
    ),
    colorScheme: ColorScheme.fromSeed(
      seedColor: primary_color,
      primary: primary_color,
      secondary: secondary_color,
      surface: background,
    ),
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: const BorderSide(color: main_input_border, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: const BorderSide(color: secoundary_input_border, width: 2.0),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: Size(double.infinity, 60),
        backgroundColor: AppTheme.primary_color,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(30.0)),
        ),
      ),

    ),
  );
  // static final ThemeData dark_theme = ThemeData.dark().copyWith(
  //   appBarTheme: AppBarTheme(
  //     backgroundColor: Colors.black,
  //     foregroundColor: Colors.white,
  //     elevation: 1,
  //   ),
  //   colorScheme: ColorScheme.dark(surface: Color.fromARGB(255, 0, 90, 1)),
  // );
}
