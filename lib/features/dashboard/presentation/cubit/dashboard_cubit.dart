import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:souqplus_vendor_app/core/networking/api/api_result.dart';
import 'package:souqplus_vendor_app/features/dashboard/data/models/dashboard_stats_model.dart';
import 'package:souqplus_vendor_app/features/dashboard/domain/usecases/get_dashboard_stats_usecase.dart';

part 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  final GetDashboardStatsUseCase getDashboardStatsUseCase;

  DashboardCubit(this.getDashboardStatsUseCase)
    : super(const DashboardInitial());

  Future<void> fetchDashboardStats() async {
    emit(const DashboardLoading());
    final result = await getDashboardStatsUseCase();
    result.when(
      success: (stats) => emit(DashboardLoaded(stats)),
      failure: (error) => emit(
        DashboardError(
          error.apiErrorModel.message ?? 'فشل في تحميل إحصائيات المتجر',
        ),
      ),
    );
  }
}
