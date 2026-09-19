import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:souqplus_vendor_app/core/networking/api/api_result.dart';
import 'package:souqplus_vendor_app/features/products/data/models/product_model.dart';
import 'package:souqplus_vendor_app/features/products/domain/usecases/product_usecases.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final GetVendorProductsUseCase getVendorProductsUseCase;
  final AddProductUseCase addProductUseCase;
  final UpdateProductUseCase updateProductUseCase;
  final DeleteProductUseCase deleteProductUseCase;

  List<ProductEntity> _allProducts = [];

  ProductCubit({
    required this.getVendorProductsUseCase,
    required this.addProductUseCase,
    required this.updateProductUseCase,
    required this.deleteProductUseCase,
  }) : super(const ProductInitial());

  Future<void> fetchProducts() async {
    emit(const ProductLoading());
    final result = await getVendorProductsUseCase();
    result.when(
      success: (products) {
        _allProducts = products;
        emit(ProductLoaded(products));
      },
      failure: (error) => emit(ProductError(error.apiErrorModel.message ?? 'فشل في تحميل المنتجات')),
    );
  }

  void filterProducts(String query) {
    if (query.trim().isEmpty) {
      emit(ProductLoaded(_allProducts));
      return;
    }
    final filtered = _allProducts
        .where((p) =>
            p.name.toLowerCase().contains(query.toLowerCase()) ||
            p.category.toLowerCase().contains(query.toLowerCase()))
        .toList();
    emit(ProductLoaded(filtered));
  }

  Future<void> addProduct(Map<String, dynamic> data) async {
    emit(const ProductSubmitting());
    final result = await addProductUseCase(data);
    result.when(
      success: (product) {
        emit(ProductActionSuccess('تمت إضافة المنتج بنجاح'));
        fetchProducts();
      },
      failure: (error) => emit(ProductError(error.apiErrorModel.message ?? 'فشل في إضافة المنتج')),
    );
  }

  Future<void> updateProduct(String id, Map<String, dynamic> data) async {
    emit(const ProductSubmitting());
    final result = await updateProductUseCase(id, data);
    result.when(
      success: (product) {
        emit(ProductActionSuccess('تم تعديل المنتج بنجاح'));
        fetchProducts();
      },
      failure: (error) => emit(ProductError(error.apiErrorModel.message ?? 'فشل في تعديل المنتج')),
    );
  }

  Future<void> deleteProduct(String id) async {
    emit(const ProductSubmitting());
    final result = await deleteProductUseCase(id);
    result.when(
      success: (_) {
        emit(ProductActionSuccess('تم حذف المنتج بنجاح'));
        fetchProducts();
      },
      failure: (error) => emit(ProductError(error.apiErrorModel.message ?? 'فشل في حذف المنتج')),
    );
  }
}
