import 'package:flutter/material.dart';

class AppTheme {
  // PRD Design System Colors (GOVERNMENT LIGHT THEME PIVOT)
  static const Color primaryColor = Color(0xFF1D4ED8); // Authoritative Royal Blue
  static const Color accentGlow = Color(0x331D4ED8); 
  
  // Mapped to Light Hexes to prevent breaking legacy widgets
  static const Color darkBg = Color(0xFFF8FAFC); // Cool off-white
  static const Color darkSurface = Color(0xFFFFFFFF); // Pure white
  static const Color secondarySurface = Color(0xFFF1F5F9); // Slate 100
  
  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFF59E0B);
  static const Color danger = Color(0xFFDC2626);

  static const Color darkBorder = Color(0xFFE2E8F0); // Slate 200
  static const Color darkTextHi = Color(0xFF0F172A); // Slate 900
  static const Color darkTextMid = Color(0xFF64748B); // Slate 500
  static const Color pureBlack = Color(0xFFFFFFFF); // Mapped to white for generic backgrounds

  // Light Mode Colors (preserved for backward compatibility if needed)
  static const Color lightBg = Color(0xFFF7F8FA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightBorder = Color(0xFFE5E7EB);
  static const Color lightTextHi = Color(0xFF111827);
  static const Color lightTextMid = Color(0xFF6B7280);

  // Geometry Tokens
  static const double borderRadius = 16.0;

  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: lightBg,
      fontFamily: 'Inter',
      colorScheme: const ColorScheme.light(
        primary: primaryColor,
        background: lightBg,
        surface: lightSurface,
        onSurface: lightTextHi,
        outline: lightBorder,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: lightBg,
        elevation: 0,
        iconTheme: IconThemeData(color: lightTextHi),
        titleTextStyle: TextStyle(color: lightTextHi, fontSize: 18, fontWeight: FontWeight.w600),
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: lightTextHi),
        bodyMedium: TextStyle(color: lightTextHi),
        labelLarge: TextStyle(color: lightTextMid),
      ),
      cardTheme: CardThemeData(
        color: lightSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          side: const BorderSide(color: lightBorder),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: lightSurface,
        hintStyle: const TextStyle(color: lightTextMid),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: const BorderSide(color: lightBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: const BorderSide(color: lightBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: const BorderSide(color: primaryColor),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: lightTextHi,
          foregroundColor: lightSurface,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(borderRadius)),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: lightTextHi,
          side: const BorderSide(color: lightBorder),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(borderRadius)),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
      dividerTheme: const DividerThemeData(color: lightBorder),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: darkBg,
      fontFamily: 'Inter',
      colorScheme: const ColorScheme.dark(
        primary: primaryColor,
        background: darkBg,
        surface: darkSurface,
        onSurface: darkTextHi,
        outline: darkBorder,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: darkBg,
        elevation: 0,
        iconTheme: IconThemeData(color: darkTextHi),
        titleTextStyle: TextStyle(color: darkTextHi, fontSize: 18, fontWeight: FontWeight.bold),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: darkTextHi, fontWeight: FontWeight.bold),
        titleLarge: TextStyle(color: darkTextHi, fontWeight: FontWeight.bold),
        bodyLarge: TextStyle(color: darkTextHi),
        bodyMedium: TextStyle(color: darkTextHi),
        labelLarge: TextStyle(color: darkTextMid),
      ),
      cardTheme: CardThemeData(
        color: darkSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide.none,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: pureBlack,
        selectedItemColor: primaryColor,
        unselectedItemColor: darkTextMid,
      ),
      navigationRailTheme: const NavigationRailThemeData(
        backgroundColor: pureBlack,
        selectedIconTheme: IconThemeData(color: primaryColor),
        unselectedIconTheme: IconThemeData(color: darkTextMid),
        selectedLabelTextStyle: TextStyle(color: primaryColor),
        unselectedLabelTextStyle: TextStyle(color: darkTextMid),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: darkSurface,
        hintStyle: const TextStyle(color: darkTextMid),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: const BorderSide(color: darkBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: const BorderSide(color: darkBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: darkTextHi,
          elevation: 8,
          shadowColor: accentGlow,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: darkTextHi,
          side: const BorderSide(color: darkBorder),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(borderRadius)),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
      dividerTheme: const DividerThemeData(color: darkBorder),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: ZoomPageTransitionsBuilder(),
        },
      ),
    );
  }
}
