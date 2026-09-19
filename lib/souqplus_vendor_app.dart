import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:souqplus_vendor_app/core/routing/app_router.dart';
import 'package:souqplus_vendor_app/core/routing/routes_app.dart';
import 'package:souqplus_vendor_app/core/themes/app_theme.dart';

class SouqPlusVendorApp extends StatelessWidget {
  final bool onBoarding;
  const SouqPlusVendorApp({super.key, required this.onBoarding});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        title: 'سوق بلس - تطبيق التاجر',
        debugShowCheckedModeBanner: false,
        supportedLocales: const [
          Locale('ar', 'AE'), // العربية
        ],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        // RTL + Arabic locale
        locale: const Locale('ar', 'AE'),
        builder: (context, widget) =>
            Directionality(textDirection: TextDirection.rtl, child: widget!),
        theme: AppTheme.lightTheme(),
        onGenerateRoute: AppRouter.onGenerateRoute,
        initialRoute: onBoarding
            ? NamedRoutesApp.mainScreen
            : NamedRoutesApp.onBoardingScreen,
      ),
    );
  }
}
