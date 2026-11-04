import 'package:flutter/material.dart';
import 'package:food_delivery/core/constants/app_colors.dart';
import 'package:food_delivery/core/constants/app_text_styles.dart';

class AppTheme {
  AppTheme._();

  static final ColorScheme _lightColorScheme = ColorScheme.fromSeed(
    seedColor: AppColors.primary,
  );

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    colorScheme: _lightColorScheme,

    scaffoldBackgroundColor: AppColors.background,

    textTheme: AppTextStyles.textTheme,

    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: Colors.transparent,
      foregroundColor: AppColors.textPrimary,
      iconTheme: IconThemeData(
        color: AppColors.textPrimary,
      ),
    ),
  );
}