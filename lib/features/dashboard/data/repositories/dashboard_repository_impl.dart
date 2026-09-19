import 'package:souqplus_vendor_app/core/networking/api/api_result.dart';
import 'package:souqplus_vendor_app/core/networking/errors/error_handler.dart';
import 'package:souqplus_vendor_app/features/dashboard/data/datasources/dashboard_remote_data_source.dart';
import 'package:souqplus_vendor_app/features/dashboard/data/models/dashboard_stats_model.dart';

abstract class DashboardRepository {
  Future<ApiResult<DashboardStatsEntity>> getDashboardStats();
}

class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardRemoteDataSource remoteDataSource;

  DashboardRepositoryImpl(this.remoteDataSource);

  @override
  Future<ApiResult<DashboardStatsEntity>> getDashboardStats() async {
    try {
      final stats = await remoteDataSource.getDashboardStats();
      return ApiResult.success(stats);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
