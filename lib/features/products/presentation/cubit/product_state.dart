part of 'product_cubit.dart';

sealed class ProductState {
  const ProductState();
}

class ProductInitial extends ProductState {
  const ProductInitial();
}

class ProductLoading extends ProductState {
  const ProductLoading();
}

class ProductSubmitting extends ProductState {
  const ProductSubmitting();
}

class ProductLoaded extends ProductState {
  final List<ProductEntity> products;
  const ProductLoaded(this.products);
}

class ProductActionSuccess extends ProductState {
  final String message;
  const ProductActionSuccess(this.message);
}

class ProductError extends ProductState {
  final String message;
  const ProductError(this.message);
}
