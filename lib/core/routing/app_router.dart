// import 'package:flutter/material.dart';
// import 'package:souqplus_vendor_app/core/routing/routes_app.dart';
// import 'package:souqplus_vendor_app/features/authentication/presentation/views/login_screen.dart';
// import 'package:souqplus_vendor_app/features/authentication/presentation/views/register_screen.dart';
// import 'package:souqplus_vendor_app/features/on_boarding/on_boarding_screen.dart';


// /// Centralized route generator — all navigation goes through here.
// class AppRouter {
//   AppRouter._();

//   static Route<dynamic> onGenerateRoute(RouteSettings settings) {
//     switch (settings.name) {
//       case NamedRoutesApp.onBoardingScreen:
//         return _buildRoute(const OnBoardingScreen(), settings);

//       case NamedRoutesApp.loginScreen:
//         return _buildRoute(const LoginScreen(), settings);

//       case NamedRoutesApp.registerScreen:
//         return _buildRoute(const RegisterScreen(), settings);

//       case NamedRoutesApp.mainScreen:
//       case NamedRoutesApp.homeScreen:
//       //   return _buildRoute(const MainScreen(), settings);

//       // case NamedRoutesApp.categoriesScreen:
//       //   return _buildRoute(const CategoriesScreen(), settings);

//       case NamedRoutesApp.storesByCategoryScreen:
//         final args = settings.arguments as Map<String, dynamic>;
//         return _buildRoute(
//           StoresByCategoryScreen(
//             categoryId: args['categoryId'] as String,
//             categoryName: args['categoryName'] as String,
//           ),
//           settings,
//         );

//       case NamedRoutesApp.storeProductsScreen:
//         final args = settings.arguments as Map<String, dynamic>;
//         return _buildRoute(
//           StoreProductsScreen(
//             storeId: args['storeId'] as String,
//             storeName: args['storeName'] as String,
//           ),
//           settings,
//         );

//       case NamedRoutesApp.storeDetailsScreen:
//         final args = settings.arguments as Map<String, dynamic>;
//         return _buildRoute(
//           StoreDetailsScreen(storeId: args['storeId'] as String),
//           settings,
//         );

//       case NamedRoutesApp.productDetailsScreen:
//         final args = settings.arguments as Map<String, dynamic>;
//         return _buildRoute(
//           ProductDetailsScreen(productId: args['productId'] as String),
//           settings,
//         );

//       case NamedRoutesApp.cartScreen:
//         return _buildRoute(const CartScreen(), settings);

//       case NamedRoutesApp.checkoutScreen:
//         return _buildRoute(const CheckoutScreen(), settings);

//       default:
//         return _buildRoute(
//           const Scaffold(
//             body: Center(child: Text('الصفحة غير موجودة')),
//           ),
//           settings,
//         );
//     }
//   }

//   static MaterialPageRoute _buildRoute(Widget page, RouteSettings settings) {
//     return MaterialPageRoute(
//       builder: (_) => page,
//       settings: settings,
//     );
//   }
// }
