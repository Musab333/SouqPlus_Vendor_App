part of 'store_cubit.dart';

sealed class StoreState {
  const StoreState();
}

class StoreInitial extends StoreState {
  const StoreInitial();
}

class StoreLoading extends StoreState {
  const StoreLoading();
}

class StoreUpdating extends StoreState {
  const StoreUpdating();
}

class StoreLoaded extends StoreState {
  final StoreEntity store;
  const StoreLoaded(this.store);
}

class StoreUpdateSuccess extends StoreState {
  final StoreEntity store;
  const StoreUpdateSuccess(this.store);
}

class StoreError extends StoreState {
  final String message;
  const StoreError(this.message);
}
