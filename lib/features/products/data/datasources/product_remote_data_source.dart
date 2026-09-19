import 'package:souqplus_vendor_app/core/networking/api/api_endpoints.dart';
import 'package:souqplus_vendor_app/core/networking/api/dio_consumer.dart';
import 'package:souqplus_vendor_app/features/products/data/models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getVendorProducts();
  Future<ProductModel> addProduct(Map<String, dynamic> data);
  Future<ProductModel> updateProduct(String id, Map<String, dynamic> data);
  Future<void> deleteProduct(String id);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final DioConsumer apiConsumer;

  List<ProductModel> _inMemoryProducts = ProductModel.mockList();

  ProductRemoteDataSourceImpl(this.apiConsumer);

  @override
  Future<List<ProductModel>> getVendorProducts() async {
    try {
      final response = await apiConsumer.get(ApiEndpoints.vendorProducts);
      if (response is List) {
        return response.map((item) => ProductModel.fromJson(item as Map<String, dynamic>)).toList();
      }
      return _inMemoryProducts;
    } catch (_) {
      return _inMemoryProducts;
    }
  }

  @override
  Future<ProductModel> addProduct(Map<String, dynamic> data) async {
    final newProduct = ProductModel(
      id: 'p_${DateTime.now().millisecondsSinceEpoch}',
      name: data['name'] as String? ?? 'منتج جديد',
      description: data['description'] as String? ?? '',
      price: (data['price'] as num?)?.toDouble() ?? 0.0,
      discountPrice: (data['discount_price'] as num?)?.toDouble(),
      quantity: (data['quantity'] as num?)?.toInt() ?? 10,
      category: data['category'] as String? ?? 'عام',
      imageUrl: data['image_url'] as String?,
      isAvailable: data['is_available'] as bool? ?? true,
      sku: data['sku'] as String?,
    );
    _inMemoryProducts = [newProduct, ..._inMemoryProducts];
    return newProduct;
  }

  @override
  Future<ProductModel> updateProduct(String id, Map<String, dynamic> data) async {
    final index = _inMemoryProducts.indexWhere((p) => p.id == id);
    if (index != -1) {
      final old = _inMemoryProducts[index];
      final updated = ProductModel(
        id: old.id,
        name: data['name'] as String? ?? old.name,
        description: data['description'] as String? ?? old.description,
        price: (data['price'] as num?)?.toDouble() ?? old.price,
        discountPrice: (data['discount_price'] as num?)?.toDouble() ?? old.discountPrice,
        quantity: (data['quantity'] as num?)?.toInt() ?? old.quantity,
        category: data['category'] as String? ?? old.category,
        imageUrl: data['image_url'] as String? ?? old.imageUrl,
        isAvailable: data['is_available'] as bool? ?? old.isAvailable,
        sku: data['sku'] as String? ?? old.sku,
      );
      _inMemoryProducts[index] = updated;
      return updated;
    }
    throw Exception('المنتج غير موجود');
  }

  @override
  Future<void> deleteProduct(String id) async {
    _inMemoryProducts.removeWhere((p) => p.id == id);
  }
}
