import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData get darkTheme {
    final textTheme = GoogleFonts.poppinsTextTheme(
      ThemeData.dark().textTheme,
    );

    const baseBackground = Color(0xFF090B10);
    const accent = Color(0xFF64D4FF);

    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: baseBackground,
      colorScheme: const ColorScheme.dark(
        primary: accent,
        secondary: Color(0xFF7A7DFF),
        surface: Color(0xFF121722),
      ),
      textTheme: textTheme.apply(
        bodyColor: Colors.white,
        displayColor: Colors.white,
      ),
      useMaterial3: true,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: const Color(0x66131A2A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}
