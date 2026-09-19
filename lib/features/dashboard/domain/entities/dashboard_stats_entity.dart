/// Domain entity for vendor dashboard statistics.
class DashboardStatsEntity {
  final int productsCount;
  final int ordersCount;
  final int newOrdersCount;
  final int completedOrdersCount;
  final int rejectedOrdersCount;
  final double totalSales;
  final int lowStockCount;

  const DashboardStatsEntity({
    this.productsCount = 0,
    this.ordersCount = 0,
    this.newOrdersCount = 0,
    this.completedOrdersCount = 0,
    this.rejectedOrdersCount = 0,
    this.totalSales = 0.0,
    this.lowStockCount = 0,
  });
}
