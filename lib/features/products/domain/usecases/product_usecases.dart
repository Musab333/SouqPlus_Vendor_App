import 'package:souqplus_vendor_app/core/networking/api/api_result.dart';
import 'package:souqplus_vendor_app/features/products/data/models/product_model.dart';
import 'package:souqplus_vendor_app/features/products/data/repositories/product_repository_impl.dart';

class GetVendorProductsUseCase {
  final ProductRepository repository;
  GetVendorProductsUseCase(this.repository);

  Future<ApiResult<List<ProductEntity>>> call() {
    return repository.getVendorProducts();
  }
}

class AddProductUseCase {
  final ProductRepository repository;
  AddProductUseCase(this.repository);

  Future<ApiResult<ProductEntity>> call(Map<String, dynamic> data) {
    return repository.addProduct(data);
  }
}

class UpdateProductUseCase {
  final ProductRepository repository;
  UpdateProductUseCase(this.repository);

  Future<ApiResult<ProductEntity>> call(String id, Map<String, dynamic> data) {
    return repository.updateProduct(id, data);
  }
}

class DeleteProductUseCase {
  final ProductRepository repository;
  DeleteProductUseCase(this.repository);

  Future<ApiResult<void>> call(String id) {
    return repository.deleteProduct(id);
  }
}
