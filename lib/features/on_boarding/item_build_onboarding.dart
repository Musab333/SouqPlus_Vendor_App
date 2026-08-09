import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_vendor_app/features/on_boarding/onboarding_data.dart';

class BuildOnBoardingItem extends StatelessWidget {
  final OnBoardingData onBoardingData;
  final int pageNumber;
  final int totalPages;

  const BuildOnBoardingItem({
    required this.onBoardingData,
    required this.pageNumber,
    required this.totalPages,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        return Column(
          children: [
            Container(
              width: double.infinity,
              height: constraints.maxHeight * .55,
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 22.h),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: .86),
                borderRadius: BorderRadius.circular(32.r),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0F172A).withValues(alpha: .08),
                    blurRadius: 28,
                    offset: const Offset(0, 18),
                  ),
                ],
              ),
              child: Image.asset(onBoardingData.image, fit: BoxFit.contain),
            ),
            SizedBox(height: 28.h),
            Text(
              '$pageNumber / $totalPages',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colorScheme.primary,
                fontSize: 13.sp,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              onBoardingData.titleDecription,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: const Color(0xFF111827),
                fontSize: 24.sp,
                fontWeight: FontWeight.w800,
                height: 1.25,
              ),
            ),
            SizedBox(height: 14.h),
            Text(
              onBoardingData.subTitleDecription,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: const Color(0xFF64748B),
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                height: 1.75,
              ),
            ),
          ],
        );
      },
    );
  }
}
