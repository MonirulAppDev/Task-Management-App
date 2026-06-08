import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_bar_theme.dart';
import 'card_theme.dart';
import 'input_decoration.dart';
import 'text_theme.dart';
import 'button_theme.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: 'Inter',
      primaryColor: AppColors.forestGreen,
      scaffoldBackgroundColor: AppColors.lightBackground,
      colorScheme: const ColorScheme.light(
        primary: AppColors.forestGreen,
        secondary: AppColors.deepCharcoal,
        tertiary: AppColors.tertiaryLight,
        surface: AppColors.lightMintGreen,
        error: AppColors.error,
      ),
      appBarTheme: MyAppBarTheme.lightAppBarTheme,
      cardTheme: AppCardTheme.lightCardTheme,
      textTheme: AppTextTheme.lightTextTheme,
      inputDecorationTheme: AppInputDecoration.lightInputDecorationTheme,
      elevatedButtonTheme: AppButtonTheme.lightElevatedButtonTheme,
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: 'Inter',
      primaryColor: AppColors.forestGreen,
      scaffoldBackgroundColor: AppColors.darkBackground,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.forestGreen,
        secondary: AppColors.lightMintGreen,
        tertiary: AppColors.tertiaryDark,
        surface: Color(0xFF1E1E1E),
        error: AppColors.error,
      ),
      appBarTheme: MyAppBarTheme.darkAppBarTheme,
      cardTheme: AppCardTheme.darkCardTheme,
      textTheme: AppTextTheme.darkTextTheme,
      inputDecorationTheme: AppInputDecoration.darkInputDecorationTheme,
      elevatedButtonTheme: AppButtonTheme.darkElevatedButtonTheme,
    );
  }
}
