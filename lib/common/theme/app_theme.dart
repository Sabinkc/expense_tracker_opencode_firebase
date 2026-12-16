import 'package:expense_tracker/common/constants/app_colors.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get lightTheme {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.blueGray,
      onPrimary: Colors.white,
      secondary: AppColors.darkGray,
      onSecondary: Colors.white,
      error: Color(0xFFB3261E),
      onError: Colors.white,
      surface: Colors.white,
      onSurface: AppColors.darkGray,
      outline: AppColors.lightGray,
      outlineVariant: AppColors.lightGray,
      primaryContainer: Color(0xFFD8E2EA),
      onPrimaryContainer: AppColors.darkGray,
      secondaryContainer: Color(0xFFE7E7D2),
      onSecondaryContainer: AppColors.darkGray,
      surfaceContainerHighest: Color(0xFFF2F2E6),
      onSurfaceVariant: Color(0xFF5E5E5E),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.softCream,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        foregroundColor: AppColors.darkGray,
      ),
      textTheme: ThemeData.light().textTheme.apply(
            bodyColor: AppColors.darkGray,
            displayColor: AppColors.darkGray,
          ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        labelStyle: const TextStyle(color: AppColors.darkGray),
        hintStyle: const TextStyle(color: Color(0xFF7A7A7A)),
        prefixIconColor: AppColors.blueGray,
        suffixIconColor: AppColors.blueGray,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.lightGray),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.lightGray),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.blueGray, width: 1.4),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFB3261E)),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFB3261E), width: 1.4),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.blueGray,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.lightGray,
          disabledForegroundColor: AppColors.darkGray,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.blueGray,
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: AppColors.darkGray,
        contentTextStyle: TextStyle(color: AppColors.softCream),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
