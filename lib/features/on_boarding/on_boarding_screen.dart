import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:souqplus_vendor_app/core/cache/cache_helper.dart';
import 'package:souqplus_vendor_app/core/routing/routes_app.dart';
import 'package:souqplus_vendor_app/core/themes/color_manager.dart';
import 'package:souqplus_vendor_app/features/on_boarding/item_build_onboarding.dart';
import 'package:souqplus_vendor_app/features/on_boarding/onboarding_data.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController onBoardingController = PageController();

  int currentIndex = 0;
  bool isLast = false;

  @override
  void dispose() {
    onBoardingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFEFF6FF), Color(0xFFF8FAFC), Color(0xFFFFFFFF)],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.fromLTRB(24.w, 14.h, 24.w, 24.h),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 45.w,
                        height: 45.w,
                        decoration: BoxDecoration(
                          color: ColorsManager.mainColor,
                          borderRadius: BorderRadius.circular(14.r),
                          boxShadow: [
                            BoxShadow(
                              color: ColorsManager.mainColor.withValues(
                                alpha: .16.r,
                              ),
                              blurRadius: 18.r,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.shopping_bag_rounded,
                          color: ColorsManager.whiteColor,
                          size: 24.sp,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'سوق بلس - Souq Plus',
                              style: TextStyle(
                                color: ColorsManager.blackColor,
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              'تطبيق التسوق الموثوق',
                              style: TextStyle(
                                color: ColorsManager.lightGrayColor,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: submitAndSaveOnBoarding,
                        style: TextButton.styleFrom(
                          foregroundColor: ColorsManager.mainColor,
                          padding: EdgeInsets.symmetric(
                            horizontal: 14.w,
                            vertical: 8.h,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14.r),
                          ),
                        ),
                        child: Text(
                          'تخطي',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  Expanded(
                    child: PageView.builder(
                      controller: onBoardingController,
                      onPageChanged: (int index) {
                        setState(() {
                          currentIndex = index;
                          isLast = index == onBoardingDataList.length - 1;
                        });
                      },
                      physics: const BouncingScrollPhysics(),
                      itemBuilder: (context, index) => BuildOnBoardingItem(
                        onBoardingData: onBoardingDataList[index],
                        pageNumber: index + 1,
                        totalPages: onBoardingDataList.length,
                      ),
                      itemCount: onBoardingDataList.length,
                    ),
                  ),
                  SizedBox(height: 22.h),
                  SmoothPageIndicator(
                    controller: onBoardingController,
                    count: onBoardingDataList.length,
                    effect: ExpandingDotsEffect(
                      dotColor: const Color(0xFFCBD5E1),
                      activeDotColor: ColorsManager.mainColor,
                      dotHeight: 8.h,
                      dotWidth: 8.w,
                      spacing: 7.w,
                      expansionFactor: 4,
                    ),
                  ),
                  SizedBox(height: 24.h),
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 56.h,
                          child: FilledButton(
                            onPressed: _handlePrimaryAction,
                            style: FilledButton.styleFrom(
                              backgroundColor: ColorsManager.mainColor,
                              foregroundColor: ColorsManager.whiteColor,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18.r),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  isLast ? 'ابدأ الآن' : 'التالي',
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Icon(
                                  isLast
                                      ? Icons.check_rounded
                                      : Icons.arrow_forward_rounded,
                                  size: 22.sp,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      if (currentIndex > 0) ...[
                        SizedBox(width: 12.w),
                        SizedBox(
                          width: 56.w,
                          height: 56.h,
                          child: IconButton(
                            onPressed: () {
                              onBoardingController.previousPage(
                                duration: const Duration(milliseconds: 450),
                                curve: Curves.easeOutCubic,
                              );
                            },
                            style: IconButton.styleFrom(
                              backgroundColor: colorScheme.surface,
                              foregroundColor: ColorsManager.mainColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18.r),
                              ),
                            ),
                            icon: Icon(
                              Icons.arrow_forward_rounded,
                              size: 22.sp,
                            ),
                            tooltip: 'السابق',
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _handlePrimaryAction() {
    if (isLast) {
      submitAndSaveOnBoarding();
      return;
    }

    onBoardingController.nextPage(
      duration: const Duration(milliseconds: 550),
      curve: Curves.easeOutCubic,
    );
  }

  void submitAndSaveOnBoarding() {
    CacheHelper()
        .saveData(key: 'onboarding', value: true)
        .then(
          (value) => {
            if (value)
              {
                Navigator.pushReplacementNamed(
                  context,
                  NamedRoutesApp.homeScreen,
                ),
              },
          },
        );
  }
}
