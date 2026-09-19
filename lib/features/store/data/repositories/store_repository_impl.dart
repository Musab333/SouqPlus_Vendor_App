import 'package:souqplus_vendor_app/core/networking/api/api_result.dart';
import 'package:souqplus_vendor_app/core/networking/errors/error_handler.dart';
import 'package:souqplus_vendor_app/features/store/data/datasources/store_remote_data_source.dart';
import 'package:souqplus_vendor_app/features/store/data/models/store_model.dart';

abstract class StoreRepository {
  Future<ApiResult<StoreEntity>> getMyStore();
  Future<ApiResult<StoreEntity>> updateStore(Map<String, dynamic> data);
}

class StoreRepositoryImpl implements StoreRepository {
  final StoreRemoteDataSource remoteDataSource;

  StoreRepositoryImpl(this.remoteDataSource);

  @override
  Future<ApiResult<StoreEntity>> getMyStore() async {
    try {
      final store = await remoteDataSource.getMyStore();
      return ApiResult.success(store);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<StoreEntity>> updateStore(Map<String, dynamic> data) async {
    try {
      final store = await remoteDataSource.updateStore(data);
      return ApiResult.success(store);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
