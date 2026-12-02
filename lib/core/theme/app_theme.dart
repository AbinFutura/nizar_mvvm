import 'package:flutter/material.dart';
import 'package:mvvm_arc/core/constants/app_sizes.dart';
import 'package:mvvm_arc/core/theme/app_colors.dart';
import 'package:mvvm_arc/core/theme/app_text_theme.dart';

class AppTheme {
  //light theme
  static final lightTheme = buildTheme(
    brightness: Brightness.light,
    primary: AppColors.primary,
    background: AppColors.lightBackground,
    surface: AppColors.lightSurface,
    textColor: AppColors.lightText,
    borderColor: AppColors.lightBorder,
  );

  //dark theme
  static final darkThem = buildTheme(
    brightness: Brightness.dark,
    primary: AppColors.darkPrimary,
    background: AppColors.darkBackground,
    surface: AppColors.darkSurface,
    textColor: AppColors.darkText,
    borderColor: AppColors.darkBorder,
  );

  //--------------------------------------------------------------------

  static ThemeData buildTheme({
    required Brightness brightness,
    required Color primary,
    required Color background,
    required Color surface,
    required Color textColor,
    required Color borderColor,
  }) {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: brightness,
        ).copyWith(
          primary: primary,
          surface: surface,
          onSurface: textColor,
          outline: borderColor,
          onPrimary: brightness == Brightness.dark
              ? AppColors.darkBackground
              : Colors.white,
        );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: background,

      textTheme: AppTextTheme.textTheme.apply(
        bodyColor: textColor,
        displayColor: textColor,
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: textColor,
        elevation: 0,
        centerTitle: true,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: colorScheme.onPrimary,
          minimumSize: Size(0, AppSizes.buttonHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: primary,

          minimumSize: Size(0, AppSizes.buttonHeight),
          side: BorderSide(color: primary),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
          ),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        fillColor: surface,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
          borderSide: BorderSide(color: borderColor),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
          borderSide: BorderSide(color: primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
          borderSide: BorderSide(color: AppColors.error, width: 2),
        ),
      ),

      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
        ),
      ),

      iconTheme: IconThemeData(color: textColor, size: AppSizes.iconSize),

      dividerTheme: DividerThemeData(color: borderColor, thickness: 1),
      
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: primary,
        foregroundColor: colorScheme.onPrimary,
      ),
    );
  }
}
