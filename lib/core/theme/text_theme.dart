import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextTheme {
  const AppTextTheme._();

  static const String _fontFamily = 'Inter';

  static TextTheme get lightTextTheme {
    return const TextTheme(
      // Display
      displayLarge: TextStyle(
        color: AppColors.deepCharcoal,
        fontSize: 29,
        fontWeight: FontWeight.w400,
        fontFamily: _fontFamily,
      ),
      displayMedium: TextStyle(
        color: AppColors.deepCharcoal,
        fontSize: 25,
        fontWeight: FontWeight.w400,
        fontFamily: _fontFamily,
      ),
      displaySmall: TextStyle(
        color: AppColors.deepCharcoal,
        fontSize: 23,
        fontWeight: FontWeight.w400,
        fontFamily: _fontFamily,
      ),

      // Headline
      headlineLarge: TextStyle(
        color: AppColors.deepCharcoal,
        fontSize: 21,
        fontWeight: FontWeight.bold,
        fontFamily: _fontFamily,
      ),
      headlineMedium: TextStyle(
        color: AppColors.deepCharcoal,
        fontSize: 19,
        fontWeight: FontWeight.w600,
        fontFamily: _fontFamily,
      ),
      headlineSmall: TextStyle(
        color: AppColors.deepCharcoal,
        fontSize: 17,
        fontWeight: FontWeight.w600,
        fontFamily: _fontFamily,
      ),

      // Title
      titleLarge: TextStyle(
        color: AppColors.deepCharcoal,
        fontSize: 17,
        fontWeight: FontWeight.w600,
        fontFamily: _fontFamily,
      ),
      titleMedium: TextStyle(
        color: AppColors.deepCharcoal,
        fontSize: 17,
        fontWeight: FontWeight.w600,
        fontFamily: _fontFamily,
      ),
      titleSmall: TextStyle(
        color: AppColors.deepCharcoal,
        fontSize: 17,
        fontWeight: FontWeight.w600,
        fontFamily: _fontFamily,
      ),

      // Body
      bodyLarge: TextStyle(
        color: AppColors.deepCharcoal,
        fontSize: 17,
        fontWeight: FontWeight.w400,
        fontFamily: _fontFamily,
      ),
      bodyMedium: TextStyle(
        color: AppColors.deepCharcoal,
        fontSize: 15,
        fontWeight: FontWeight.w400,
        fontFamily: _fontFamily,
      ),
      bodySmall: TextStyle(
        color: AppColors.deepCharcoal,
        fontSize: 13,
        fontWeight: FontWeight.w400,
        fontFamily: _fontFamily,
      ),

      // Label
      labelLarge: TextStyle(
        color: AppColors.deepCharcoal,
        fontSize: 13,
        fontWeight: FontWeight.w500,
        fontFamily: _fontFamily,
      ),
      labelMedium: TextStyle(
        color: AppColors.deepCharcoal,
        fontSize: 11,
        fontWeight: FontWeight.w500,
        fontFamily: _fontFamily,
      ),
      labelSmall: TextStyle(
        color: AppColors.deepCharcoal,
        fontSize: 9,
        fontWeight: FontWeight.w500,
        fontFamily: _fontFamily,
      ),
    );
  }

  static TextTheme get darkTextTheme {
    return const TextTheme(
      // Display
      displayLarge: TextStyle(
        color: Colors.white,
        fontSize: 28,
        fontWeight: FontWeight.w400,
        fontFamily: _fontFamily,
      ),
      displayMedium: TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.w400,
        fontFamily: _fontFamily,
      ),
      displaySmall: TextStyle(
        color: Colors.white,
        fontSize: 22,
        fontWeight: FontWeight.w400,
        fontFamily: _fontFamily,
      ),

      // Headline
      headlineLarge: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        fontFamily: _fontFamily,
      ),
      headlineMedium: TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        fontFamily: _fontFamily,
      ),
      headlineSmall: TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        fontFamily: _fontFamily,
      ),

      // Title
      titleLarge: TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        fontFamily: _fontFamily,
      ),
      titleMedium: TextStyle(
        color: Colors.white,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        fontFamily: _fontFamily,
      ),
      titleSmall: TextStyle(
        color: Colors.white,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        fontFamily: _fontFamily,
      ),

      // Body
      bodyLarge: TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.w400,
        fontFamily: _fontFamily,
      ),
      bodyMedium: TextStyle(
        color: Colors.white70,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        fontFamily: _fontFamily,
      ),
      bodySmall: TextStyle(
        color: Colors.white70,
        fontSize: 12,
        fontWeight: FontWeight.w400,
        fontFamily: _fontFamily,
      ),

      // Label
      labelLarge: TextStyle(
        color: Colors.white,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        fontFamily: _fontFamily,
      ),
      labelMedium: TextStyle(
        color: Colors.white,
        fontSize: 10,
        fontWeight: FontWeight.w500,
        fontFamily: _fontFamily,
      ),
      labelSmall: TextStyle(
        color: Colors.white,
        fontSize: 8,
        fontWeight: FontWeight.w500,
        fontFamily: _fontFamily,
      ),
    );
  }
}
