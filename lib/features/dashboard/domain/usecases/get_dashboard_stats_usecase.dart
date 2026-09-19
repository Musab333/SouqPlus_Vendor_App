import 'package:souqplus_vendor_app/core/networking/api/api_result.dart';
import 'package:souqplus_vendor_app/features/dashboard/data/models/dashboard_stats_model.dart';
import 'package:souqplus_vendor_app/features/dashboard/data/repositories/dashboard_repository_impl.dart';

class GetDashboardStatsUseCase {
  final DashboardRepository repository;

  GetDashboardStatsUseCase(this.repository);

  Future<ApiResult<DashboardStatsEntity>> call() {
    return repository.getDashboardStats();
  }
}
