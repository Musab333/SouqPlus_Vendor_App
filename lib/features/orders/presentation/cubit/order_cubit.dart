import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:souqplus_vendor_app/core/networking/api/api_result.dart';
import 'package:souqplus_vendor_app/features/orders/data/models/order_model.dart';
import 'package:souqplus_vendor_app/features/orders/domain/usecases/order_usecases.dart';

part 'order_state.dart';

class OrderCubit extends Cubit<OrderState> {
  final GetVendorOrdersUseCase getVendorOrdersUseCase;
  final AcceptOrderUseCase acceptOrderUseCase;
  final RejectOrderUseCase rejectOrderUseCase;
  final UpdateOrderStatusUseCase updateOrderStatusUseCase;

  List<OrderEntity> _allOrders = [];
  String _currentFilter = 'all';

  OrderCubit({
    required this.getVendorOrdersUseCase,
    required this.acceptOrderUseCase,
    required this.rejectOrderUseCase,
    required this.updateOrderStatusUseCase,
  }) : super(const OrderInitial());

  Future<void> fetchOrders() async {
    emit(const OrderLoading());
    final result = await getVendorOrdersUseCase();
    result.when(
      success: (orders) {
        _allOrders = orders;
        _applyFilter(_currentFilter);
      },
      failure: (error) => emit(OrderError(error.apiErrorModel.message ?? 'فشل في تحميل الطلبات')),
    );
  }

  void filterOrders(String status) {
    _currentFilter = status;
    _applyFilter(status);
  }

  void _applyFilter(String status) {
    if (status == 'all') {
      emit(OrderLoaded(_allOrders, currentFilter: 'all'));
    } else {
      final filtered = _allOrders.where((o) => o.status == status).toList();
      emit(OrderLoaded(filtered, currentFilter: status));
    }
  }

  Future<void> acceptOrder(String orderId) async {
    emit(const OrderActionLoading());
    final result = await acceptOrderUseCase(orderId);
    result.when(
      success: (_) {
        emit(const OrderActionSuccess('تم قبول الطلب بنجاح'));
        fetchOrders();
      },
      failure: (error) => emit(OrderError(error.apiErrorModel.message ?? 'فشل في قبول الطلب')),
    );
  }

  Future<void> rejectOrder(String orderId, {String? reason}) async {
    emit(const OrderActionLoading());
    final result = await rejectOrderUseCase(orderId, reason: reason);
    result.when(
      success: (_) {
        emit(const OrderActionSuccess('تم رفض الطلب'));
        fetchOrders();
      },
      failure: (error) => emit(OrderError(error.apiErrorModel.message ?? 'فشل في رفض الطلب')),
    );
  }

  Future<void> updateOrderStatus(String orderId, String status) async {
    emit(const OrderActionLoading());
    final result = await updateOrderStatusUseCase(orderId, status);
    result.when(
      success: (_) {
        emit(const OrderActionSuccess('تم تحديث حالة الطلب بنجاح'));
        fetchOrders();
      },
      failure: (error) => emit(OrderError(error.apiErrorModel.message ?? 'فشل في تحديث حالة الطلب')),
    );
  }
}
