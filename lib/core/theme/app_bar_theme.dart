import 'package:flutter/material.dart';

class MyAppBarTheme {
  const MyAppBarTheme._();

  static AppBarTheme get lightAppBarTheme => const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        iconTheme: IconThemeData(color: Color(0xFF2A2E30)), // AppColors.deepCharcoal
        titleTextStyle: TextStyle(
          color: Color(0xFF2A2E30),
          fontSize: 20,
          fontWeight: FontWeight.w700,
          fontFamily: 'Inter',
        ),
      );

  static AppBarTheme get darkAppBarTheme => const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          fontFamily: 'Inter',
        ),
      );
}
