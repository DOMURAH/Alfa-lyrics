import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_premium_app/core/constants/app_colors.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.deepBlack,
      canvasColor: AppColors.deepBlack,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.iceCyan,
        secondary: AppColors.electricViolet,
        surface: AppColors.surfaceGray,
        onPrimary: Colors.black,
        onSecondary: Colors.white,
      ),
      textTheme:
          GoogleFonts.interTextTheme(ThemeData.dark().textTheme).copyWith(
        bodyLarge: GoogleFonts.inter(fontSize: 16, color: Colors.white70),
        titleLarge:
            GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700),
        headlineSmall:
            GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700),
      ),
      appBarTheme: const AppBarTheme(
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(color: Colors.white70),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surfaceGray.withOpacity(0.94),
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
          side: BorderSide(color: Colors.white.withOpacity(0.08)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.surfaceGray.withOpacity(0.98),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.surfaceGray.withOpacity(0.96),
        contentTextStyle: const TextStyle(color: Colors.white),
        actionTextColor: AppColors.iceCyan,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceGray.withOpacity(0.88),
        hintStyle: const TextStyle(color: Colors.white54),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.12)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: AppColors.iceCyan.withOpacity(0.9)),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.surfaceGray.withOpacity(0.98),
        selectedItemColor: AppColors.iceCyan,
        unselectedItemColor: Colors.white70,
        elevation: 16,
        showUnselectedLabels: true,
      ),
    );
  }
}
