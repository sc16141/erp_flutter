import 'package:edudibon_flutter_bloc/core/utils/app_colors.dart';
import 'package:edudibon_flutter_bloc/core/utils/app_sizes.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  final ThemeData themeData = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.white,
    fontFamily: GoogleFonts.openSans().fontFamily,
    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: AppColors.white,
      iconTheme: IconThemeData(color: AppColors.black, size: AppSizes.iconXLg),
      titleTextStyle: TextStyle(
        color: AppColors.black,
        fontSize: AppSizes.fontSizeXl,
        fontWeight: FontWeight.w700,
      ),
      centerTitle: false,
    ),
    textTheme: TextTheme(
      titleLarge: TextStyle(
        color: AppColors.heading1,
        fontSize: AppSizes.fontSizeXXL,
        fontWeight: FontWeight.bold,
        height: 1.5,
      ),
      titleMedium: TextStyle(
        color: AppColors.black,
        fontSize: AppSizes.fontSizeXl,
        fontWeight: FontWeight.bold,
        height: 1.5,
      ),
      titleSmall: TextStyle(
        color: AppColors.heading1,
        fontSize: AppSizes.fontSizeSm,
        fontWeight: FontWeight.bold,
        height: 1.5,
      ),
      bodyLarge: TextStyle(
        color: AppColors.textPrimary,
        fontSize: AppSizes.fontSizeSm,
        fontWeight: FontWeight.bold,
        height: 1.5,
      ),
      bodyMedium: TextStyle(
        color: AppColors.black,
        fontSize: AppSizes.fontSizeSm,
        fontWeight: FontWeight.w500,
        height: 1.5,
      ),
      bodySmall: TextStyle(
        color: AppColors.heading1,
        fontSize: AppSizes.fontSizeXs,
        fontWeight: FontWeight.w500,
        height: 1.5,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.elevatedButtonColor,
        foregroundColor: AppColors.inActiveElevatedButtonColor,
        disabledBackgroundColor: AppColors.inActiveElevatedButtonColor,
        textStyle: TextStyle(
          fontSize: AppSizes.fontSizeSm,
          fontWeight: FontWeight.w600,
          color: AppColors.white,
        ),
        padding: EdgeInsets.symmetric(
          vertical: AppSizes.sm,
          horizontal: AppSizes.lg,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.sm),
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: AppColors.elevatedButtonColor),
        foregroundColor: AppColors.grey,
        disabledBackgroundColor: AppColors.inActiveElevatedButtonColor,
        textStyle: TextStyle(
          fontSize: AppSizes.fontSizeSm,
          fontWeight: FontWeight.w600,
          color: AppColors.elevatedButtonColor,
        ),
        padding: EdgeInsets.symmetric(
          vertical: AppSizes.sm,
          horizontal: AppSizes.lg,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.sm),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      isDense: true,
      contentPadding: EdgeInsets.symmetric(
        vertical: AppSizes.sm,
        horizontal: AppSizes.md,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.inputFieldRadius),
        borderSide: BorderSide(color: AppColors.grey),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.inputFieldRadius),
        borderSide: BorderSide(color: AppColors.grey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.inputFieldRadius),
        borderSide: BorderSide(color: AppColors.heading1),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.inputFieldRadius),
        borderSide: BorderSide(color: Colors.red.shade700),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.inputFieldRadius),
        borderSide: BorderSide(color: Colors.red.shade700),
      ),
      hintStyle: TextStyle(
        color: AppColors.inputHintTextStyle,
        fontSize: AppSizes.fontSizeXl,
      ),
      errorStyle: TextStyle(
        color: AppColors.error,
        fontSize: AppSizes.fontSizeLg,
      ),
      labelStyle: TextStyle(
        color: AppColors.grey,
        fontSize: AppSizes.fontSizeLg,
        fontWeight: FontWeight.w300,
      ),
    ),
    iconTheme: IconThemeData(color: AppColors.grey, size: AppSizes.iconMd),
    dividerColor: AppColors.grey,
    dividerTheme: DividerThemeData(
      color: AppColors.grey,
      thickness: AppSizes.dividerHeight,
      space: AppSizes.sm,
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.all(AppColors.white),
      checkColor: WidgetStateProperty.all(AppColors.grey),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.sm),
      ),
    ),
  );
}
