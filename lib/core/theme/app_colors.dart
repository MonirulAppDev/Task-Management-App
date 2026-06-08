import 'package:flutter/material.dart';

class AppColors {
  const AppColors._();

  // Primary brand colors
  static const Color forestGreen = Color(0xFF0A5C43);
  static const Color lightMintGreen = Color(0xFF87D6A9);
  static const Color deepCharcoal = Color(0xFF2A2E30);

  // Secondary/Accent colors
  static const Color yellow = Color(0xFFFFF4D2);
  static const Color blue = Color(0xFFE0F0FF);
  static const Color pink = Color(0xFFFDE2E4);

  // Background colors
  static const Color lightBackground = lightMintGreen;
  static const Color darkBackground = Color(0xFF121212);
  
  // Gradient colors (from Login Screen)
  static const Color gradientStart = Color(0xFFF2FAF5);
  static const Color gradientMiddle = Color(0xFFD8F3E5);

  static const Color gradientStartDark = Color(0xFF1A1F1D);
  static const Color gradientMiddleDark = Color(0xFF121212);

  // Card & Glassmorphism (Modern API)
  // These are not const because withValues() is evaluated at runtime
  static final Color cardBackgroundLight = Colors.white.withValues(alpha: 0.6);
  static final Color cardBorderLight = Colors.white.withValues(alpha: 0.5);
  
  static final Color cardBackgroundDark = Colors.black.withValues(alpha: 0.6);
  static final Color cardBorderDark = Colors.white.withValues(alpha: 0.1);

  // Semantic colors
  static const Color error = Color(0xFFEF4444);
  static const Color success = Color(0xFF10B981);

  // Tertiary colors
  static const Color tertiaryLight = Colors.black38;
  static const Color tertiaryDark = Colors.white38;
}
