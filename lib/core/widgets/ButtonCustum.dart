import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_vendor_app/core/themes/color_manager.dart';

class ButtonCustum extends StatelessWidget {
  final String? textButton;
  final void Function()? onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final double borderRadius;
  final double height;
  final double? fontSize;
  final Widget? suffixIcon;
  final Widget? prefixIcon;

  const ButtonCustum({
    this.textButton,
    this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.borderRadius = 14,
    this.height = 50,
    this.fontSize,
    this.suffixIcon,
    this.prefixIcon,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? ColorsManager.mainColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (prefixIcon != null) ...[prefixIcon!, SizedBox(width: 8.w)],
            Text(
              textButton ?? "Login",
              style: TextStyle(
                fontSize: fontSize ?? 16,
                color: textColor ?? Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (suffixIcon != null) ...[SizedBox(width: 8.w), suffixIcon!],
          ],
        ),
      ),
    );
  }
}
