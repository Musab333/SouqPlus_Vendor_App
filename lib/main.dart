import 'package:flutter/material.dart';
import 'package:souqplus_vendor_app/core/cache/cache_helper.dart';
import 'package:souqplus_vendor_app/core/database/sqliteDB.dart';
import 'package:souqplus_vendor_app/souqplus_vendor_app.dart';

// Entry point of the application
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize Database
  await SQLiteDatabase().database;
  // Initialize Cache
  await CacheHelper().init();
  // Initialize date formatting for Arabic locale
  //await initializeDateFormatting('ar');
  final bool onBoarding =
      CacheHelper.sharedPreferences.getBool('onboarding') ?? false;
  // Run the app with the onboarding status
  runApp(SouqPlusVendorApp(onBoarding: onBoarding));
}
