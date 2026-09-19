import 'package:flutter/material.dart';

/// Primary design system color definitions.
class ColorsManager {
  static const Color mainColor = Color(0xFF9C27B0);
  static const Color primaryColor = Color(0xFFFAFAFA);
  static const Color blackColor = Color(0xFF1B1D21);
  static const Color whiteColor = Color(0xFFFFFFFF);
  static const Color lightGrayColor = Color(0xFF8F96A3);

  // Extended palette
  static const Color errorColor = Color(0xFFE53935);
  static const Color successColor = Color(0xFF43A047);
  static const Color warningColor = Color(0xFFFFA726);
  static const Color dividerColor = Color(0xFFE4E6EB);
  static const Color cardBackgroundColor = Color(0xFFF8F9FA);
  static const Color shimmerBaseColor = Color(0xFFE0E0E0);
  static const Color shimmerHighlightColor = Color(0xFFF5F5F5);
  static const Color discountColor = Color(0xFFE53935);
  static const Color ratingColor = Color(0xFFFFC107);
  static const Color surfaceColor = Color(0xFFF1F3F5);
}

/// Alias / Utility class for backward & forward compatibility across features.
class ColorManager {
  static Color get primary => ColorsManager.mainColor;
  static Color get darkBlue => ColorsManager.blackColor;
  static Color get gray => ColorsManager.lightGrayColor;
  static Color get lightGray => ColorsManager.dividerColor;
  static Color get coralRed => ColorsManager.errorColor;
  static Color get mainColor => ColorsManager.mainColor;
  static Color get white => ColorsManager.whiteColor;
}
