import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  // Initialize SharedPreferences instance
  static late SharedPreferences sharedPreferences;

  // Initialize the cache helper by getting the SharedPreferences instance
  static init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  // Save to cache with different data types (String, int, bool, double)
  static Future<bool> saveData({
    required String key,
    required dynamic value,
  }) async {
    if (value is String) return await sharedPreferences.setString(key, value);
    if (value is int) return await sharedPreferences.setInt(key, value);
    if (value is bool) return await sharedPreferences.setBool(key, value);

    return await sharedPreferences.setDouble(key, value);
  }

  // Get data from cache with different data types (String, int, bool, double)
  static Future<bool> removeData({required String key}) async {
    return await sharedPreferences.remove(key);
  }
}
