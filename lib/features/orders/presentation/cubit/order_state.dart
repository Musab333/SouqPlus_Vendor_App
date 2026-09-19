part of 'order_cubit.dart';

sealed class OrderState {
  const OrderState();
}

class OrderInitial extends OrderState {
  const OrderInitial();
}

class OrderLoading extends OrderState {
  const OrderLoading();
}

class OrderActionLoading extends OrderState {
  const OrderActionLoading();
}

class OrderLoaded extends OrderState {
  final List<OrderEntity> orders;
  final String currentFilter;
  const OrderLoaded(this.orders, {required this.currentFilter});
}

class OrderActionSuccess extends OrderState {
  final String message;
  const OrderActionSuccess(this.message);
}

class OrderError extends OrderState {
  final String message;
  const OrderError(this.message);
}
