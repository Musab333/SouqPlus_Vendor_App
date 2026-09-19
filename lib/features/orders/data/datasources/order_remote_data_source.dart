import 'package:souqplus_vendor_app/core/networking/api/api_endpoints.dart';
import 'package:souqplus_vendor_app/core/networking/api/dio_consumer.dart';
import 'package:souqplus_vendor_app/features/orders/data/models/order_model.dart';

abstract class OrderRemoteDataSource {
  Future<List<OrderModel>> getVendorOrders();
  Future<OrderModel> acceptOrder(String orderId);
  Future<OrderModel> rejectOrder(String orderId, {String? reason});
  Future<OrderModel> updateOrderStatus(String orderId, String status);
}

class OrderRemoteDataSourceImpl implements OrderRemoteDataSource {
  final DioConsumer apiConsumer;
  List<OrderModel> _inMemoryOrders = OrderModel.mockList();

  OrderRemoteDataSourceImpl(this.apiConsumer);

  @override
  Future<List<OrderModel>> getVendorOrders() async {
    try {
      final response = await apiConsumer.get(ApiEndpoints.vendorOrders);
      if (response is List) {
        return response.map((e) => OrderModel.fromJson(e as Map<String, dynamic>)).toList();
      }
      return _inMemoryOrders;
    } catch (_) {
      return _inMemoryOrders;
    }
  }

  @override
  Future<OrderModel> acceptOrder(String orderId) async {
    return updateOrderStatus(orderId, 'accepted');
  }

  @override
  Future<OrderModel> rejectOrder(String orderId, {String? reason}) async {
    final index = _inMemoryOrders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      final old = _inMemoryOrders[index];
      final updated = OrderModel(
        id: old.id,
        orderNumber: old.orderNumber,
        customerName: old.customerName,
        customerPhone: old.customerPhone,
        shippingAddress: old.shippingAddress,
        items: old.items,
        totalPrice: old.totalPrice,
        status: 'rejected',
        createdAt: old.createdAt,
        rejectionReason: reason ?? 'رفض بواسطة التاجر',
      );
      _inMemoryOrders[index] = updated;
      return updated;
    }
    throw Exception('الطلب غير موجود');
  }

  @override
  Future<OrderModel> updateOrderStatus(String orderId, String status) async {
    final index = _inMemoryOrders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      final old = _inMemoryOrders[index];
      final updated = OrderModel(
        id: old.id,
        orderNumber: old.orderNumber,
        customerName: old.customerName,
        customerPhone: old.customerPhone,
        shippingAddress: old.shippingAddress,
        items: old.items,
        totalPrice: old.totalPrice,
        status: status,
        createdAt: old.createdAt,
        rejectionReason: old.rejectionReason,
      );
      _inMemoryOrders[index] = updated;
      return updated;
    }
    throw Exception('الطلب غير موجود');
  }
}
