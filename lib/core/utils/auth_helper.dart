import 'package:flutter/material.dart';
import 'package:souqplus_vendor_app/core/Cache/secure_storage_helper.dart';
import 'package:souqplus_vendor_app/core/routing/routes_app.dart';
import 'package:souqplus_vendor_app/core/utils/app_message.dart';

class AuthHelper {
  AuthHelper._();

  /// Check if auth token exists in secure storage
  static Future<bool> isLoggedIn() async {
    final token = await SecureStorageHelper.read(key: 'auth_token');
    return token != null && token.isNotEmpty;
  }

  /// Require auth guard: if logged in, executes [onAuthenticated].
  /// Otherwise, shows a friendly bottom sheet asking the user to login/register.
  static Future<void> requireAuth(
    BuildContext context, {
    required VoidCallback onAuthenticated,
    String message = 'يرجى تسجيل الدخول أو إنشاء حساب لإكمال هذه العملية',
  }) async {
    final loggedIn = await isLoggedIn();
    if (loggedIn) {
      onAuthenticated();
    } else {
      if (!context.mounted) return;
      AppMessage.showMessageBottomSheet(
        context,
        title: 'تسجيل الدخول مطلوب 🔐',
        message: message,
        buttonText: 'تسجيل الدخول / إنشاء حساب',
        icon: Icons.lock_outline_rounded,
        iconColor: const Color(0xFF9C27B0),
        onPressed: () {
          Navigator.pushNamed(context, NamedRoutesApp.loginScreen);
        },
      );
    }
  }
}
