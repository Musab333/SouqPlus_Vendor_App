import 'package:souqplus_vendor_app/core/networking/api/api_result.dart';
import 'package:souqplus_vendor_app/features/store/domain/entities/store_entity.dart';

abstract class StoreRepository {
  Future<ApiResult<StoreEntity>> getMyStore();
  Future<ApiResult<StoreEntity>> updateStore(Map<String, dynamic> data);
}
