import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppCardTheme {
  const AppCardTheme._();

  static CardThemeData get lightCardTheme => CardThemeData(
    color: AppColors.cardBackgroundLight,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(24),
      side: BorderSide(
        color: AppColors.cardBorderLight,
        width: 1,
      ),
    ),
    clipBehavior: Clip.antiAlias,
  );

  static CardThemeData get darkCardTheme => CardThemeData(
    color: AppColors.cardBackgroundDark,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(24),
      side: BorderSide(color: AppColors.cardBorderDark, width: 1),
    ),
    clipBehavior: Clip.antiAlias,
  );
}
