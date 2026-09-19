import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_vendor_app/core/themes/color_manager.dart';
import 'package:souqplus_vendor_app/core/themes/font_weight_helper.dart';

/// Centralized Text Styles Manager for SouqPlus App.
class StylesManager {
  StylesManager._();

  static TextStyle get font12Regular => TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeightHelper.regular,
        color: ColorsManager.lightGrayColor,
        fontFamily: 'Cairo',
      );

  static TextStyle get font12Medium => TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeightHelper.medium,
        color: ColorsManager.blackColor,
        fontFamily: 'Cairo',
      );

  static TextStyle get font14Regular => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeightHelper.regular,
        color: ColorsManager.blackColor,
        fontFamily: 'Cairo',
      );

  static TextStyle get font14Medium => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeightHelper.medium,
        color: ColorsManager.blackColor,
        fontFamily: 'Cairo',
      );

  static TextStyle get font14SemiBold => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeightHelper.semiBold,
        color: ColorsManager.blackColor,
        fontFamily: 'Cairo',
      );

  static TextStyle get font16Regular => TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeightHelper.regular,
        color: ColorsManager.blackColor,
        fontFamily: 'Cairo',
      );

  static TextStyle get font16Medium => TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeightHelper.medium,
        color: ColorsManager.blackColor,
        fontFamily: 'Cairo',
      );

  static TextStyle get font16Bold => TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeightHelper.bold,
        color: ColorsManager.blackColor,
        fontFamily: 'Cairo',
      );

  static TextStyle get font16SemiBold => TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeightHelper.semiBold,
        color: ColorsManager.blackColor,
        fontFamily: 'Cairo',
      );

  static TextStyle get font18SemiBold => TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeightHelper.semiBold,
        color: ColorsManager.blackColor,
        fontFamily: 'Cairo',
      );

  static TextStyle get font20Bold => TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeightHelper.bold,
        color: ColorsManager.blackColor,
        fontFamily: 'Cairo',
      );

  static TextStyle get font24Bold => TextStyle(
        fontSize: 24.sp,
        fontWeight: FontWeightHelper.bold,
        color: ColorsManager.blackColor,
        fontFamily: 'Cairo',
      );
}

/// Alias for compatibility
typedef TextStyles = StylesManager;
