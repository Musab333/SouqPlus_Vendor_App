import 'package:souqplus_vendor_app/core/networking/api/api_result.dart';
import 'package:souqplus_vendor_app/features/store/data/models/store_model.dart';
import 'package:souqplus_vendor_app/features/store/data/repositories/store_repository_impl.dart';

class GetMyStoreUseCase {
  final StoreRepository repository;
  GetMyStoreUseCase(this.repository);

  Future<ApiResult<StoreEntity>> call() {
    return repository.getMyStore();
  }
}

class UpdateStoreUseCase {
  final StoreRepository repository;
  UpdateStoreUseCase(this.repository);

  Future<ApiResult<StoreEntity>> call(Map<String, dynamic> data) {
    return repository.updateStore(data);
  }
}
