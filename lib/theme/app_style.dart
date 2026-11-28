import 'package:flutter/material.dart';

// Shared Campus Companion styles adapted from the Midterm application.
class AppStyle {
  AppStyle._();
  static const Color green = Color(0xFF206B4B);
  static const Color paleGreen = Color(0xFFE4F1E9);
  static const Color avatarGreen = Color(0xFFC7E3D3);
  static const Color background = Color(0xFFF5F8F5);
  static const Color ink = Color(0xFF23362D);
  static const Color muted = Color(0xFF52665B);
  static const Color line = Color(0xFFDCE6DF);

  static const TextStyle sectionTitle = TextStyle(
    color: green,
    fontSize: 20,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle body = TextStyle(
    color: ink,
    fontSize: 15,
    height: 1.45,
  );

  static BoxDecoration panel({Color color = Colors.white}) {
    return BoxDecoration(
      color: color,
      border: Border.all(color: line),
      borderRadius: BorderRadius.circular(16),
    );
  }

  static ButtonStyle primaryButton() {
    return ElevatedButton.styleFrom(
      backgroundColor: green,
      foregroundColor: Colors.white,
      minimumSize: const Size(0, 48),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 0,
      textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
    );
  }
  static const double maxContentWidth = 640;
  static const double pagePadding = 16;
  static const double sectionSpacing = 24;

  static const TextStyle welcomeTitle = TextStyle(
    color: green,
    fontSize: 26,
    fontWeight: FontWeight.w700,
  );

  static ThemeData lightTheme() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: green).copyWith(
        primary: green,
        onPrimary: Colors.white,
        surface: Colors.white,
        onSurface: ink,
      ),
      scaffoldBackgroundColor: background,
      appBarTheme: const AppBarTheme(
        backgroundColor: green,
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(style: primaryButton()),
    );
  }
}
