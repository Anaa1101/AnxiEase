import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryColor = Color(0xFF4A90E2); // Blue
  static const Color secondaryColor = Color(0xFF50E3C2); // Turquoise
  static const Color backgroundColor = Color(0xFFF7F7F7); // Light Gray
  static const Color textColor = Color(0xFF333333); // Dark Gray
  static const Color accentColor = Color(0xFFFFA07A); // Light Salmon
}

final ThemeData appTheme = ThemeData(
  colorScheme: ColorScheme(
    primary: AppColors.primaryColor,
    secondary: AppColors.accentColor,
    surface: Colors.white,
    background: AppColors.backgroundColor,
    error: Colors.red,
    onPrimary: Colors.white,
    onSecondary: Colors.black,
    onSurface: AppColors.textColor,
    onBackground: AppColors.textColor,
    onError: Colors.white,
    brightness: Brightness.light,
  ),
  scaffoldBackgroundColor: AppColors.backgroundColor,
  textTheme: TextTheme(
    bodyMedium: TextStyle(color: AppColors.textColor, fontSize: 16), // bodyText1 in older versions
    bodySmall: TextStyle(color: AppColors.textColor, fontSize: 14),  // bodyText2 in older versions
    titleLarge: TextStyle(color: Colors.white, fontSize: 20), // headline6 in older versions
    titleMedium: TextStyle(color: AppColors.textColor, fontSize: 24), // headline5 in older versions
  ),
  appBarTheme: AppBarTheme(
    color: AppColors.primaryColor,
    titleTextStyle: TextStyle(color: Colors.white, fontSize: 20), // For AppBar titles
  ),
  buttonTheme: ButtonThemeData(
    buttonColor: AppColors.primaryColor,
    textTheme: ButtonTextTheme.primary,
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.primaryColor),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.secondaryColor),
    ),
  ),
);


