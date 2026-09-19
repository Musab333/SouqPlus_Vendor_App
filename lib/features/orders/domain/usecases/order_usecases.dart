import 'package:souqplus_vendor_app/core/networking/api/api_result.dart';
import 'package:souqplus_vendor_app/features/orders/data/models/order_model.dart';
import 'package:souqplus_vendor_app/features/orders/data/repositories/order_repository_impl.dart';

class GetVendorOrdersUseCase {
  final OrderRepository repository;
  GetVendorOrdersUseCase(this.repository);

  Future<ApiResult<List<OrderEntity>>> call() {
    return repository.getVendorOrders();
  }
}

class AcceptOrderUseCase {
  final OrderRepository repository;
  AcceptOrderUseCase(this.repository);

  Future<ApiResult<OrderEntity>> call(String orderId) {
    return repository.acceptOrder(orderId);
  }
}

class RejectOrderUseCase {
  final OrderRepository repository;
  RejectOrderUseCase(this.repository);

  Future<ApiResult<OrderEntity>> call(String orderId, {String? reason}) {
    return repository.rejectOrder(orderId, reason: reason);
  }
}

class UpdateOrderStatusUseCase {
  final OrderRepository repository;
  UpdateOrderStatusUseCase(this.repository);

  Future<ApiResult<OrderEntity>> call(String orderId, String status) {
    return repository.updateOrderStatus(orderId, status);
  }
}
