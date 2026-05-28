import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.backgroundEnd,
      primaryColor: AppColors.primaryButton,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primaryButton,
        surface: AppColors.cardBackground,
      ),
      useMaterial3: true,
    );
  }
}
