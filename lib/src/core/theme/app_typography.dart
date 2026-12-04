import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_font_weights.dart';
import 'app_fonts.dart';
import 'app_sizes.dart';

/// Light va Dark rejimlar uchun [TextTheme] va tayyor matn uslublari.
abstract final class AppTypography {
  static TextTheme _buildTextTheme(Color primaryTextColor, Color secondaryTextColor) {
    return TextTheme(
      displayLarge: TextStyle(
        fontFamily: AppFonts.primary,
        fontSize: AppSizes.fontCounter,
        fontWeight: AppFontWeights.bold,
        color: primaryTextColor,
      ),
      displayMedium: TextStyle(
        fontFamily: AppFonts.primary,
        fontSize: AppSizes.fontDisplay,
        fontWeight: AppFontWeights.bold,
        color: primaryTextColor,
      ),
      headlineSmall: TextStyle(
        fontFamily: AppFonts.primary,
        fontSize: AppSizes.fontXxl,
        fontWeight: AppFontWeights.semiBold,
        color: primaryTextColor,
      ),
      titleLarge: TextStyle(
        fontFamily: AppFonts.primary,
        fontSize: AppSizes.fontXl,
        fontWeight: AppFontWeights.semiBold,
        color: primaryTextColor,
      ),
      titleMedium: TextStyle(
        fontFamily: AppFonts.primary,
        fontSize: AppSizes.fontLg,
        fontWeight: AppFontWeights.semiBold,
        color: primaryTextColor,
      ),
      bodyLarge: TextStyle(
        fontFamily: AppFonts.primary,
        fontSize: AppSizes.fontLg,
        fontWeight: AppFontWeights.regular,
        color: primaryTextColor,
      ),
      bodyMedium: TextStyle(
        fontFamily: AppFonts.primary,
        fontSize: AppSizes.fontMd,
        fontWeight: AppFontWeights.regular,
        color: primaryTextColor,
      ),
      bodySmall: TextStyle(
        fontFamily: AppFonts.primary,
        fontSize: AppSizes.fontSm,
        fontWeight: AppFontWeights.regular,
        color: secondaryTextColor,
      ),
      labelLarge: TextStyle(
        fontFamily: AppFonts.primary,
        fontSize: AppSizes.fontMd,
        fontWeight: AppFontWeights.semiBold,
        color: primaryTextColor,
      ),
      labelSmall: TextStyle(
        fontFamily: AppFonts.primary,
        fontSize: AppSizes.fontXs,
        fontWeight: AppFontWeights.medium,
        color: secondaryTextColor,
      ),
    );
  }

  static final TextTheme lightTextTheme = _buildTextTheme(
    AppColors.dark,
    AppColors.grey,
  );

  static final TextTheme darkTextTheme = _buildTextTheme(
    AppColors.white,
    AppColors.grey,
  );

  /// Kod bloklari uchun alohida monospace uslubi.
  static TextStyle codeStyle(Color color) => TextStyle(
        fontFamily: AppFonts.mono,
        fontSize: AppSizes.fontSm,
        fontWeight: AppFontWeights.medium,
        color: color,
        height: 1.5,
      );
}
