import 'package:flutter/material.dart';

enum AppThemeMode { pastel, neon, wood }

class AppColorScheme {
  final String name;
  final Color primary;
  final Color secondary;
  final Color accent;
  final Color background;
  final Color surface;
  final Color containerBackground;
  final Gradient backgroundGradient;

  const AppColorScheme({
    required this.name,
    required this.primary,
    required this.secondary,
    required this.accent,
    required this.background,
    required this.surface,
    required this.containerBackground,
    required this.backgroundGradient,
  });
}

class TapZenThemes {
  static final AppColorScheme pastelLight = AppColorScheme(
    name: 'Pastel',
    primary: const Color(0xFFB8E6F5),
    secondary: const Color(0xFFFFC7E1),
    accent: const Color(0xFFD5F4E6),
    background: const Color(0xFFFEF9F3),
    surface: const Color(0xFFFFFFFF),
    containerBackground: const Color(0xFFF5F5F5),
    backgroundGradient: const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xFFB8E6F5),
        Color(0xFFFFC7E1),
        Color(0xFFD5F4E6),
      ],
    ),
  );

  static final AppColorScheme neonLight = AppColorScheme(
    name: 'Neon',
    primary: const Color(0xFF00FF88),
    secondary: const Color(0xFFFF006E),
    accent: const Color(0xFF00D9FF),
    background: const Color(0xFF0A0E27),
    surface: const Color(0xFF1A1F3A),
    containerBackground: const Color(0xFF2D1B69),
    backgroundGradient: const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xFF0A0E27),
        Color(0xFF2D1B69),
        Color(0xFF1A1F3A),
      ],
    ),
  );

  static final AppColorScheme woodLight = AppColorScheme(
    name: 'Wood',
    primary: const Color(0xFFA0522D),
    secondary: const Color(0xFF8B4513),
    accent: const Color(0xFFD2B48C),
    background: const Color(0xFFFAF0E6),
    surface: const Color(0xFFF5DEB3),
    containerBackground: const Color(0xFFDEB887),
    backgroundGradient: const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xFFA0522D),
        Color(0xFFF5DEB3),
        Color(0xFF8B4513),
      ],
    ),
  );

  static ThemeData buildTheme(AppColorScheme colorScheme, bool isDark) {
    return ThemeData(
      useMaterial3: true,
      brightness: isDark ? Brightness.dark : Brightness.light,
      colorScheme: ColorScheme(
        brightness: isDark ? Brightness.dark : Brightness.light,
        primary: colorScheme.primary,
        onPrimary: Colors.white,
        secondary: colorScheme.secondary,
        onSecondary: Colors.white,
        tertiary: colorScheme.accent,
        onTertiary: Colors.white,
        error: const Color(0xFFB00020),
        onError: Colors.white,
        background: colorScheme.background,
        onBackground: isDark ? Colors.white : Colors.black,
        surface: colorScheme.surface,
        onSurface: isDark ? Colors.white : Colors.black,
      ),
      scaffoldBackgroundColor: colorScheme.background,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        elevation: 0,
        iconTheme: IconThemeData(
          color: colorScheme.primary,
        ),
        titleTextStyle: TextStyle(
          color: colorScheme.primary,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      cardTheme: CardThemeData(
        color: colorScheme.containerBackground,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primary,
        foregroundColor: Colors.white,
      ),
    );
  }

  static ThemeData pastelTheme(bool isDark) => buildTheme(pastelLight, isDark);
  static ThemeData neonTheme(bool isDark) => buildTheme(neonLight, isDark);
  static ThemeData woodTheme(bool isDark) => buildTheme(woodLight, isDark);
}
