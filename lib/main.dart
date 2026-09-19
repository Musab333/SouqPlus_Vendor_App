import 'package:flutter/material.dart';
import 'package:souqplus_vendor_app/core/cache/cache_helper.dart';
import 'package:souqplus_vendor_app/core/database/sqliteDB.dart';
import 'package:souqplus_vendor_app/core/di/dependency_injection.dart';
import 'package:souqplus_vendor_app/souqplus_vendor_app.dart';

// Entry point of the application
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize Dependency Injection Container
  await initGetIt();
  // Initialize Database
  await SQLiteDatabase().database;
  // Initialize Cache
  await CacheHelper().init();

  final bool onBoarding =
      CacheHelper.sharedPreferences.getBool('onboarding') ?? false;

  // Run the app with the onboarding status
  runApp(SouqPlusVendorApp(onBoarding: onBoarding));
}
