import 'package:flutter/material.dart';
import 'package:souqplus_vendor_app/core/routing/routes_app.dart';
import 'package:souqplus_vendor_app/features/authentication/presentation/views/login_screen.dart';
import 'package:souqplus_vendor_app/features/authentication/presentation/views/register_screen.dart';
import 'package:souqplus_vendor_app/features/main_shell/presentation/views/main_screen.dart';
import 'package:souqplus_vendor_app/features/on_boarding/on_boarding_screen.dart';
import 'package:souqplus_vendor_app/features/store/presentation/views/store_management_screen.dart';
import 'package:souqplus_vendor_app/features/products/presentation/views/products_screen.dart';
import 'package:souqplus_vendor_app/features/products/presentation/views/add_edit_product_screen.dart';
import 'package:souqplus_vendor_app/features/products/presentation/views/product_details_screen.dart';
import 'package:souqplus_vendor_app/features/products/data/models/product_model.dart';
import 'package:souqplus_vendor_app/features/orders/presentation/views/orders_screen.dart';
import 'package:souqplus_vendor_app/features/orders/presentation/views/order_details_screen.dart';
import 'package:souqplus_vendor_app/features/orders/data/models/order_model.dart';
import 'package:souqplus_vendor_app/features/notifications/presentation/views/notifications_screen.dart';
import 'package:souqplus_vendor_app/features/profile/presentation/views/profile_screen.dart';

/// Centralized route generator — all navigation goes through here.
class AppRouter {
  AppRouter._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case NamedRoutesApp.onBoardingScreen:
        return _buildRoute(const OnBoardingScreen(), settings);

      case NamedRoutesApp.loginScreen:
        return _buildRoute(const LoginScreen(), settings);

      case NamedRoutesApp.registerScreen:
        return _buildRoute(const RegisterScreen(), settings);

      case NamedRoutesApp.mainScreen:
      case NamedRoutesApp.homeScreen:
        return _buildRoute(const MainScreen(), settings);

      case NamedRoutesApp.storeManagementScreen:
        return _buildRoute(const StoreManagementScreen(), settings);

      case NamedRoutesApp.productsScreen:
        return _buildRoute(const ProductsScreen(), settings);

      case NamedRoutesApp.addProductScreen:
        return _buildRoute(const AddEditProductScreen(), settings);

      case NamedRoutesApp.editProductScreen:
        final args = settings.arguments as Map<String, dynamic>?;
        final product = args?['product'] as ProductEntity?;
        return _buildRoute(AddEditProductScreen(product: product), settings);

      case NamedRoutesApp.productDetailsScreen:
        final args = settings.arguments as Map<String, dynamic>;
        final product = args['product'] as ProductEntity;
        return _buildRoute(ProductDetailsScreen(product: product), settings);

      case NamedRoutesApp.ordersScreen:
        return _buildRoute(const OrdersScreen(), settings);

      case NamedRoutesApp.orderDetailsScreen:
        final args = settings.arguments as Map<String, dynamic>;
        final order = args['order'] as OrderEntity;
        return _buildRoute(OrderDetailsScreen(order: order), settings);

      case NamedRoutesApp.notificationsScreen:
        return _buildRoute(const NotificationsScreen(), settings);

      case NamedRoutesApp.profileScreen:
        return _buildRoute(const ProfileScreen(), settings);

      default:
        return _buildRoute(
          const Scaffold(
            body: Center(child: Text('الصفحة غير موجودة')),
          ),
          settings,
        );
    }
  }

  static MaterialPageRoute _buildRoute(Widget page, RouteSettings settings) {
    return MaterialPageRoute(
      builder: (_) => page,
      settings: settings,
    );
  }
}
