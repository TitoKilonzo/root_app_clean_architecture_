import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();
  static final light = ThemeData(brightness: Brightness.light, colorSchemeSeed: Colors.deepPurple, useMaterial3: true);
  static final dark  = ThemeData(brightness: Brightness.dark,  colorSchemeSeed: Colors.deepPurple, useMaterial3: true);
}
