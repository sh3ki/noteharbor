import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFF2C3A47);
  static const Color secondary = Color(0xFFC0794E);
  static const Color accent = Color(0xFF7FB285);
  static const Color surface = Color(0xFFF9F7F4);
  static const Color cardBg = Colors.white;
  static const Color textPrimary = Color(0xFF1A1E23);
  static const Color textSecondary = Color(0xFF8A8880);
  static const Color divider = Color(0xFFEDE9E3);

  static BoxShadow get cardShadow => BoxShadow(
    color: const Color(0xFF000000).withOpacity(0.05),
    blurRadius: 12,
    offset: const Offset(0, 4),
  );

  static const List<Color> noteColors = [
    Color(0xFFF9F7F4),
    Color(0xFFFEF3C7),
    Color(0xFFDCFCE7),
    Color(0xFFDBEAFE),
    Color(0xFFFCE7F3),
    Color(0xFFF3E8FF),
    Color(0xFFFFEDD5),
    Color(0xFFE0F2FE),
  ];

  static const List<Color> folderColors = [
    Color(0xFF2C3A47),
    Color(0xFFC0794E),
    Color(0xFF7FB285),
    Color(0xFF5B8CB8),
    Color(0xFF9B7EC8),
    Color(0xFFD4687A),
  ];

  static ThemeData get lightTheme {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: primary, surface: surface),
    );
    return base.copyWith(
      scaffoldBackgroundColor: surface,
      appBarTheme: const AppBarTheme(
        backgroundColor: surface,
        elevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: textPrimary),
        titleTextStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: textPrimary),
      ),
      cardTheme: CardTheme(color: cardBg, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(backgroundColor: primary, foregroundColor: Colors.white, elevation: 4),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: cardBg, selectedItemColor: primary, unselectedItemColor: textSecondary,
        type: BottomNavigationBarType.fixed, elevation: 0,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: primary.withOpacity(0.08),
        labelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        side: BorderSide.none,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true, fillColor: divider,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: primary, width: 2)),
        hintStyle: const TextStyle(color: textSecondary, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }
}
