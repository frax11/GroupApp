import 'package:flutter/material.dart';
import 'event_card_theme.dart';

class UIThemes {
  static const Color lightPrimary = Color(0xFFF59E0B);
  static const Color lightSecondary = Color(0xFFFCD34D);
  static const Color lightBackground = Color(0xFFFFFBEB);

  static const Color darkPrimary = Color(0xFFF97316);
  static const Color darkSecondary = Color(0xFFEA580C);
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);

  static const LinearGradient lightGradient = LinearGradient(
    colors: [lightSecondary, lightPrimary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkGradient = LinearGradient(
    colors: [Color(0xFFFB923C), darkSecondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient gradientOf(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkGradient
        : lightGradient;
  }

  static final EventCardTheme _cardExtension = EventCardTheme(
    radius: BorderRadius.circular(20),
    height: 170,
    overlay: (accent, isDark) => LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Colors.black.withValues(alpha: isDark ? 0.35 : 0.15),
        accent.withValues(alpha: isDark ? 0.75 : 0.65),
      ],
    ),
  );

  static ThemeData? get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: lightPrimary,
      scaffoldBackgroundColor: lightBackground,
      colorScheme: ColorScheme.fromSeed(
        seedColor: lightPrimary,
        brightness: Brightness.light,
        primary: lightPrimary,
        secondary: lightSecondary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black87,
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        clipBehavior: Clip.antiAlias,
        color: lightBackground,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      extensions: [_cardExtension],
    );
  }

  static ThemeData? get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: darkPrimary,
      scaffoldBackgroundColor: darkBackground,
      cardColor: darkSurface,
      colorScheme: ColorScheme.fromSeed(
        seedColor: darkPrimary,
        brightness: Brightness.dark,
        primary: darkPrimary,
        secondary: darkSecondary,
        surface: darkSurface,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        clipBehavior: Clip.antiAlias,
        color: darkSurface,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      extensions: [_cardExtension],
    );
  }
}
