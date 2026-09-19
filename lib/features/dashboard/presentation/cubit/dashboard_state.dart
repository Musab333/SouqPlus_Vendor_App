part of 'dashboard_cubit.dart';

sealed class DashboardState {
  const DashboardState();
}

class DashboardInitial extends DashboardState {
  const DashboardInitial();
}

class DashboardLoading extends DashboardState {
  const DashboardLoading();
}

class DashboardLoaded extends DashboardState {
  final DashboardStatsEntity stats;
  const DashboardLoaded(this.stats);
}

class DashboardError extends DashboardState {
  final String message;
  const DashboardError(this.message);
}
