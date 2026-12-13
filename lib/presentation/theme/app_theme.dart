import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const Color primario = Color(0xFF2E7D32);
  static const Color primarioEscuro = Color(0xFF1B5E20);
  static const Color superficie = Color(0xFFF5FBF7);
  static const Color superficieElevada = Color(0xFFFFFFFF);
  static const Color containerPrimario = Color(0xFFE8F5E9);
  static const Color neutro = Color(0xFF616161);
  static const Color neutroClaro = Color(0xFF9E9E9E);
  static const Color bordaCampo = Color(0xFF9CCC9A);

  static const double raioCard = 12;
  static const double raioSheet = 16;
  static const double paddingPagina = 16;
  static const double espacoSecao = 8;
  static const double espacoEntreCampos = 16;
  static const double larguraConteudoMax = 640;
  static const double breakpointLargo = 840;
  static const double larguraNavPersistente = 240;

  static InputDecorationTheme inputDecorationTema(
    ColorScheme colorScheme,
    TextTheme textTheme,
  ) {
    final bordaPadrao = OutlineInputBorder(
      borderRadius: BorderRadius.circular(raioCard),
      borderSide: const BorderSide(color: bordaCampo, width: 1.25),
    );
    return InputDecorationTheme(
      filled: true,
      fillColor: superficieElevada,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: bordaPadrao,
      enabledBorder: bordaPadrao,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(raioCard),
        borderSide: const BorderSide(color: primario, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(raioCard),
        borderSide: BorderSide(color: colorScheme.error),
      ),
      floatingLabelStyle: textTheme.bodySmall?.copyWith(
        fontWeight: FontWeight.w600,
        color: primarioEscuro,
      ),
      labelStyle: textTheme.bodySmall?.copyWith(
        fontWeight: FontWeight.w600,
        color: primarioEscuro,
      ),
      hintStyle: textTheme.bodyMedium?.copyWith(color: neutroClaro),
    );
  }

  static ThemeData material() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: primario,
      primary: primario,
      surface: superficie,
      brightness: Brightness.light,
    ).copyWith(
      primaryContainer: containerPrimario,
      onPrimaryContainer: primarioEscuro,
      outlineVariant: const Color(0xFFE0E0E0),
    );

    final base = ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
    );

    final textTheme = base.textTheme.copyWith(
      titleLarge: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: primarioEscuro,
      ),
      titleMedium: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: primarioEscuro,
      ),
      bodyMedium: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: primarioEscuro,
      ),
      bodySmall: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: neutro,
      ),
      labelSmall: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
        color: neutro,
      ),
    );

    return base.copyWith(
      scaffoldBackgroundColor: superficie,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: primario,
        foregroundColor: Colors.white,
        centerTitle: true,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          color: Colors.white,
          fontSize: 20,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: primario,
        foregroundColor: Colors.white,
      ),
      drawerTheme: const DrawerThemeData(backgroundColor: superficieElevada),
      cardTheme: CardThemeData(
        color: superficieElevada,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(raioCard),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      inputDecorationTheme: inputDecorationTema(colorScheme, textTheme),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primario,
          minimumSize: const Size.fromHeight(48),
          side: const BorderSide(color: primario),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(raioCard),
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: superficieElevada,
        selectedColor: containerPrimario,
        labelStyle: textTheme.bodyMedium,
        side: BorderSide(color: colorScheme.outlineVariant),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(raioCard),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primario,
          foregroundColor: Colors.white,
          // Evita largura infinita em Row (ex.: banner); barras usam SizedBox(width: ∞).
          minimumSize: const Size(0, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(raioCard),
          ),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colorScheme.outlineVariant,
        thickness: 1,
      ),
      listTileTheme: const ListTileThemeData(
        minVerticalPadding: 4,
        contentPadding: EdgeInsets.symmetric(horizontal: 16),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(raioCard),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: superficieElevada,
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(raioSheet),
        ),
      ),
    );
  }
}