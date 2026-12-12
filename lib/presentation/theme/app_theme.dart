import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const Color primario = Color(0xFF2E7D32);
  static const Color primarioEscuro = Color(0xFF1B5E20);
  static const Color superficie = Color(0xFFF5FBF7);

  static ThemeData material() {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primario,
        primary: primario,
        surface: superficie,
        brightness: Brightness.light,
      ),
    );
    return base.copyWith(
      scaffoldBackgroundColor: superficie,
      appBarTheme: const AppBarTheme(
        backgroundColor: primario,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: primario,
        foregroundColor: Colors.white,
      ),
      drawerTheme: const DrawerThemeData(backgroundColor: Colors.white),
    );
  }
}