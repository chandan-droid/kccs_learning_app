import 'package:flutter/material.dart';

class AppColors {
  // Light Mode
  static const Color primary = Color(0xFFE53935);       // Bright red
  static const Color secondary = Color(0xFFFF7043);     // Soft orange
  static const Color accent = Color(0xFF7E57C2);        // Deep purple
  static const Color highlight = Color(0xFF42A5F5);     // Light blue

  static const Color backgroundLight = Color(0xFFFFEBEE);   // Light pinkish background
  static const Color cardBackgroundLight = Color(0xFFFFFFFF);
  static const Color iconBackgroundLight = Color(0xFFFFCDD2);

  static const Color textPrimaryLight = Color(0xFF212121);  // Dark
  static const Color textSecondaryLight = Color(0xFF757575);
  static const Color borderLight = Color(0xFFE0E0E0);
  static const Color shadowLight = Color(0x33000000);
  static const Color cardGradientStartLight = Color(0xFFFFCDD2);
  static const Color cardGradientEndLight = Color(0xFFF5F5F5);

  // Dark Mode
  static const Color backgroundDark = Color(0xFF121212);    // Very dark
  static const Color cardBackgroundDark = Color(0xFF1E1E1E);
  static const Color iconBackgroundDark = Color(0xFF2C2C2C);

  static const Color textPrimaryDark = Color(0xFFF5F5F5);   // Light text
  static const Color textSecondaryDark = Color(0xFFBDBDBD);
  static const Color borderDark = Color(0xFF424242);
  static const Color shadowDark = Color(0x66000000);
  static const Color cardGradientStartDark = Color(0xFF2C2C2C);
  static const Color cardGradientEndDark = Color(0xFF1E1E1E);

  // Status Colors (Common)
  static const Color success = Color(0xFF43A047);
  static const Color warning = Color(0xFFFDD835);
  static const Color danger = Color(0xFFD32F2F);
  static const Color info = Color(0xFF29B6F6);
  static const Color disabled = Color(0xFFBDBDBD);
}


final lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: AppColors.primary,
  scaffoldBackgroundColor: AppColors.backgroundLight,
  cardColor: AppColors.cardBackgroundLight,
  iconTheme: const IconThemeData(color: AppColors.primary),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: AppColors.textPrimaryLight),
    bodyMedium: TextStyle(color: AppColors.textSecondaryLight),
  ),
);

final darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: AppColors.primary,
  scaffoldBackgroundColor: AppColors.backgroundDark,
  cardColor: AppColors.cardBackgroundDark,
  iconTheme: const IconThemeData(color: AppColors.primary),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: AppColors.textPrimaryDark),
    bodyMedium: TextStyle(color: AppColors.textSecondaryDark),
  ),
);
