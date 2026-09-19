import 'package:souqplus_vendor_app/core/networking/api/api_result.dart';
import 'package:souqplus_vendor_app/core/networking/errors/error_handler.dart';
import 'package:souqplus_vendor_app/features/products/data/datasources/product_remote_data_source.dart';
import 'package:souqplus_vendor_app/features/products/data/models/product_model.dart';

abstract class ProductRepository {
  Future<ApiResult<List<ProductEntity>>> getVendorProducts();
  Future<ApiResult<ProductEntity>> addProduct(Map<String, dynamic> data);
  Future<ApiResult<ProductEntity>> updateProduct(
    String id,
    Map<String, dynamic> data,
  );
  Future<ApiResult<void>> deleteProduct(String id);
}

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl(this.remoteDataSource);

  @override
  Future<ApiResult<List<ProductEntity>>> getVendorProducts() async {
    try {
      final products = await remoteDataSource.getVendorProducts();
      return ApiResult.success(products);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<ProductEntity>> addProduct(Map<String, dynamic> data) async {
    try {
      final product = await remoteDataSource.addProduct(data);
      return ApiResult.success(product);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<ProductEntity>> updateProduct(
    String id,
    Map<String, dynamic> data,
  ) async {
    try {
      final product = await remoteDataSource.updateProduct(id, data);
      return ApiResult.success(product);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<void>> deleteProduct(String id) async {
    try {
      await remoteDataSource.deleteProduct(id);
      return ApiResult.success(null);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
