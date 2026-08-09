import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_vendor_app/core/themes/color_manager.dart';
import 'package:souqplus_vendor_app/core/themes/font_weight_helper.dart';

/// Shared auth header with logo and title — used by both Login and Register.
class AuthHeaderWidget extends StatelessWidget {
  final String title;
  final String subtitle;

  const AuthHeaderWidget({
    required this.title,
    required this.subtitle,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 20.h),
        Container(
          width: 80.w,
          height: 80.w,
          decoration: BoxDecoration(
            color: ColorsManager.mainColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(24.r),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24.r),
            child: Image.asset('assets/images/logo.png', fit: BoxFit.contain),
          ),
        ),
        SizedBox(height: 20.h),
        Text(
          title,
          style: TextStyle(
            fontSize: 26.sp,
            fontWeight: FontWeightHelper.bold,
            color: ColorsManager.blackColor,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeightHelper.regular,
            color: ColorsManager.lightGrayColor,
          ),
        ),
        SizedBox(height: 32.h),
      ],
    );
  }
}
