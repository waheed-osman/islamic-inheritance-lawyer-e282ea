import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFF0F2522);
  static const Color secondary = Color(0xFFC5A880);
  static const Color accent = Color(0xFFD4AF37);
  static const Color onHero = Colors.white;

  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF0F2522), Color(0xFF1B3B37)],
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
  );

  static const double pagePadding = 16.0;
  static const double cardRadius = 16.0;

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          primary: primary,
          secondary: secondary,
          tertiary: accent,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        cardTheme: CardThemeData(
          elevation: 1.5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(cardRadius),
          ),
          color: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          brightness: Brightness.dark,
          primary: primary,
          secondary: secondary,
          tertiary: accent,
        ),
        scaffoldBackgroundColor: const Color(0xFF121212),
        cardTheme: CardThemeData(
          elevation: 1.5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(cardRadius),
          ),
          color: const Color(0xFF1E1E1E),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1A1A1A),
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
      );
}
