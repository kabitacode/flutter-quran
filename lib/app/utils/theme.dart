import 'package:flutter/material.dart';

const bgColor = Color(0xFFFCCE9E);
const bgColorDark = Color(0xFF192655);
const typographyColor = Color(0xFF464646);
const bgColor_1 = Color(0xFFEBAF81);
const bgColor_2 = Color(0xFF2A363B);
const colorDefault = Color(0xFFFFFFFF);
// ignore: constant_identifier_names
const color_orange = Color(0xFFFFE3BB);

class AppTheme {
  static final ThemeData customTheme = ThemeData(
    primaryColor: const Color(0xFF00AFF0),
    backgroundColor: const Color(0xFFFCCE9E),
    cardColor: const Color(0xFFEBAF81),
    canvasColor: const Color(0xFFFFFFFF),
    appBarTheme: AppBarTheme(backgroundColor: bgColor),
    textTheme: const TextTheme(
        bodyLarge: TextStyle(
            fontSize: 18,
            color: Color(0xFF464646),
            fontWeight: FontWeight.bold),
        bodyMedium: TextStyle(fontSize: 14, color: Color(0xFF464646)),
        bodySmall: TextStyle(fontSize: 12, color: Color(0xFF464646))
        // Tambahkan definisi gaya teks lainnya di sini
        ),
  );
}

ThemeData themeLight = ThemeData(
  brightness: Brightness.light,
  primaryColor: bgColor,
  appBarTheme: AppBarTheme(
    elevation: 2,
    backgroundColor: bgColor,
  ),
  textTheme: TextTheme(
      bodyText1: TextStyle(
        color: bgColorDark,
      ),
      bodyText2: TextStyle(color: bgColorDark)),
);

ThemeData themeDark = ThemeData(
  brightness: Brightness.dark,
  primaryColor: bgColor,
  scaffoldBackgroundColor: bgColorDark,
  appBarTheme: AppBarTheme(backgroundColor: bgColorDark, elevation: 0),
  textTheme: TextTheme(
      bodyText1: TextStyle(
        color: colorDefault,
      ),
      bodyText2: TextStyle(color: colorDefault)),
);
