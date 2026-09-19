import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:souqplus_vendor_app/core/networking/api/dio_consumer.dart';
import 'package:souqplus_vendor_app/features/authentication/data/datasources/auth_remote_data_source.dart';
import 'package:souqplus_vendor_app/features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:souqplus_vendor_app/features/authentication/domain/repositories/auth_repository.dart';
import 'package:souqplus_vendor_app/features/authentication/domain/usecases/login_usecase.dart';
import 'package:souqplus_vendor_app/features/authentication/domain/usecases/register_usecase.dart';
import 'package:souqplus_vendor_app/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:souqplus_vendor_app/features/dashboard/data/datasources/dashboard_remote_data_source.dart';
import 'package:souqplus_vendor_app/features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'package:souqplus_vendor_app/features/dashboard/domain/usecases/get_dashboard_stats_usecase.dart';
import 'package:souqplus_vendor_app/features/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:souqplus_vendor_app/features/notifications/data/repositories/notification_repository_impl.dart';
import 'package:souqplus_vendor_app/features/notifications/presentation/cubit/notification_cubit.dart';
import 'package:souqplus_vendor_app/features/orders/data/datasources/order_remote_data_source.dart';
import 'package:souqplus_vendor_app/features/orders/data/repositories/order_repository_impl.dart';
import 'package:souqplus_vendor_app/features/orders/domain/usecases/order_usecases.dart';
import 'package:souqplus_vendor_app/features/orders/presentation/cubit/order_cubit.dart';
import 'package:souqplus_vendor_app/features/products/data/datasources/product_remote_data_source.dart';
import 'package:souqplus_vendor_app/features/products/data/repositories/product_repository_impl.dart';
import 'package:souqplus_vendor_app/features/products/domain/usecases/product_usecases.dart';
import 'package:souqplus_vendor_app/features/products/presentation/cubit/product_cubit.dart';
import 'package:souqplus_vendor_app/features/store/data/datasources/store_remote_data_source.dart';
import 'package:souqplus_vendor_app/features/store/data/repositories/store_repository_impl.dart';
import 'package:souqplus_vendor_app/features/store/domain/usecases/store_usecases.dart';
import 'package:souqplus_vendor_app/features/store/presentation/cubit/store_cubit.dart';

final getIt = GetIt.instance;

Future<void> initGetIt() async {
  // Core
  getIt.registerLazySingleton<Dio>(() => Dio());
  getIt.registerLazySingleton<DioConsumer>(() => DioConsumer(dio: getIt<Dio>()));

  // Auth Feature
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(getIt<DioConsumer>()),
  );
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(getIt<AuthRemoteDataSource>()),
  );
  getIt.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(getIt<AuthRepository>()),
  );
  getIt.registerLazySingleton<RegisterUseCase>(
    () => RegisterUseCase(getIt<AuthRepository>()),
  );
  getIt.registerFactory<AuthCubit>(
    () => AuthCubit(
      // loginUseCase: getIt<LoginUseCase>(),
      // registerUseCase: getIt<RegisterUseCase>(),
    ),
  );

  // Dashboard Feature
  getIt.registerLazySingleton<DashboardRemoteDataSource>(
    () => DashboardRemoteDataSourceImpl(getIt<DioConsumer>()),
  );
  getIt.registerLazySingleton<DashboardRepository>(
    () => DashboardRepositoryImpl(getIt<DashboardRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetDashboardStatsUseCase>(
    () => GetDashboardStatsUseCase(getIt<DashboardRepository>()),
  );
  getIt.registerFactory<DashboardCubit>(
    () => DashboardCubit(getIt<GetDashboardStatsUseCase>()),
  );

  // Store Feature
  getIt.registerLazySingleton<StoreRemoteDataSource>(
    () => StoreRemoteDataSourceImpl(),
  );
  getIt.registerLazySingleton<StoreRepository>(
    () => StoreRepositoryImpl(getIt<StoreRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetMyStoreUseCase>(
    () => GetMyStoreUseCase(getIt<StoreRepository>()),
  );
  getIt.registerLazySingleton<UpdateStoreUseCase>(
    () => UpdateStoreUseCase(getIt<StoreRepository>()),
  );
  getIt.registerFactory<StoreCubit>(
    () => StoreCubit(
      getMyStoreUseCase: getIt<GetMyStoreUseCase>(),
      updateStoreUseCase: getIt<UpdateStoreUseCase>(),
    ),
  );

  // Products Feature
  getIt.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSourceImpl(getIt<DioConsumer>()),
  );
  getIt.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(getIt<ProductRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetVendorProductsUseCase>(
    () => GetVendorProductsUseCase(getIt<ProductRepository>()),
  );
  getIt.registerLazySingleton<AddProductUseCase>(
    () => AddProductUseCase(getIt<ProductRepository>()),
  );
  getIt.registerLazySingleton<UpdateProductUseCase>(
    () => UpdateProductUseCase(getIt<ProductRepository>()),
  );
  getIt.registerLazySingleton<DeleteProductUseCase>(
    () => DeleteProductUseCase(getIt<ProductRepository>()),
  );
  getIt.registerFactory<ProductCubit>(
    () => ProductCubit(
      getVendorProductsUseCase: getIt<GetVendorProductsUseCase>(),
      addProductUseCase: getIt<AddProductUseCase>(),
      updateProductUseCase: getIt<UpdateProductUseCase>(),
      deleteProductUseCase: getIt<DeleteProductUseCase>(),
    ),
  );

  // Orders Feature
  getIt.registerLazySingleton<OrderRemoteDataSource>(
    () => OrderRemoteDataSourceImpl(getIt<DioConsumer>()),
  );
  getIt.registerLazySingleton<OrderRepository>(
    () => OrderRepositoryImpl(getIt<OrderRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetVendorOrdersUseCase>(
    () => GetVendorOrdersUseCase(getIt<OrderRepository>()),
  );
  getIt.registerLazySingleton<AcceptOrderUseCase>(
    () => AcceptOrderUseCase(getIt<OrderRepository>()),
  );
  getIt.registerLazySingleton<RejectOrderUseCase>(
    () => RejectOrderUseCase(getIt<OrderRepository>()),
  );
  getIt.registerLazySingleton<UpdateOrderStatusUseCase>(
    () => UpdateOrderStatusUseCase(getIt<OrderRepository>()),
  );
  getIt.registerFactory<OrderCubit>(
    () => OrderCubit(
      getVendorOrdersUseCase: getIt<GetVendorOrdersUseCase>(),
      acceptOrderUseCase: getIt<AcceptOrderUseCase>(),
      rejectOrderUseCase: getIt<RejectOrderUseCase>(),
      updateOrderStatusUseCase: getIt<UpdateOrderStatusUseCase>(),
    ),
  );

  // Notifications Feature
  getIt.registerLazySingleton<NotificationRemoteDataSource>(
    () => NotificationRemoteDataSourceImpl(getIt<DioConsumer>()),
  );
  getIt.registerLazySingleton<NotificationRepository>(
    () => NotificationRepositoryImpl(getIt<NotificationRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetNotificationsUseCase>(
    () => GetNotificationsUseCase(getIt<NotificationRepository>()),
  );
  getIt.registerFactory<NotificationCubit>(
    () => NotificationCubit(getIt<GetNotificationsUseCase>()),
  );
}
