import 'package:souqplus_vendor_app/core/networking/api/api_result.dart';
import 'package:souqplus_vendor_app/core/networking/errors/error_handler.dart';
import 'package:souqplus_vendor_app/features/orders/data/datasources/order_remote_data_source.dart';
import 'package:souqplus_vendor_app/features/orders/data/models/order_model.dart';

abstract class OrderRepository {
  Future<ApiResult<List<OrderEntity>>> getVendorOrders();
  Future<ApiResult<OrderEntity>> acceptOrder(String orderId);
  Future<ApiResult<OrderEntity>> rejectOrder(String orderId, {String? reason});
  Future<ApiResult<OrderEntity>> updateOrderStatus(
    String orderId,
    String status,
  );
}

class OrderRepositoryImpl implements OrderRepository {
  final OrderRemoteDataSource remoteDataSource;

  OrderRepositoryImpl(this.remoteDataSource);

  @override
  Future<ApiResult<List<OrderEntity>>> getVendorOrders() async {
    try {
      final orders = await remoteDataSource.getVendorOrders();
      return ApiResult.success(orders);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<OrderEntity>> acceptOrder(String orderId) async {
    try {
      final order = await remoteDataSource.acceptOrder(orderId);
      return ApiResult.success(order);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<OrderEntity>> rejectOrder(
    String orderId, {
    String? reason,
  }) async {
    try {
      final order = await remoteDataSource.rejectOrder(orderId, reason: reason);
      return ApiResult.success(order);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<OrderEntity>> updateOrderStatus(
    String orderId,
    String status,
  ) async {
    try {
      final order = await remoteDataSource.updateOrderStatus(orderId, status);
      return ApiResult.success(order);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
