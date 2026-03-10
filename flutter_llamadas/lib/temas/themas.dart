import 'package:flutter/material.dart';

class AppThemas {
  static const Color primary = Colors.deepPurpleAccent;
  static final ThemeData lightTheme = ThemeData.light().copyWith(
    primaryColor: primary,
    appBarTheme: const AppBarTheme(
      backgroundColor:  primary,
    ),
    listTileTheme: ListTileThemeData(titleTextStyle: TextStyle(color: primary))
  );
}
