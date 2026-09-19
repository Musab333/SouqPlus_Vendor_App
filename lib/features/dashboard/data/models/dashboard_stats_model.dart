/// Dashboard statistics entity for vendor metrics.
class DashboardStatsEntity {
  final int totalProducts;
  final int totalOrders;
  final int newOrdersCount;
  final int completedOrdersCount;
  final int rejectedOrdersCount;
  final int lowStockProductsCount;
  final double totalSalesAmount;

  const DashboardStatsEntity({
    required this.totalProducts,
    required this.totalOrders,
    required this.newOrdersCount,
    required this.completedOrdersCount,
    required this.rejectedOrdersCount,
    required this.lowStockProductsCount,
    required this.totalSalesAmount,
  });
}

class DashboardStatsModel extends DashboardStatsEntity {
  const DashboardStatsModel({
    required super.totalProducts,
    required super.totalOrders,
    required super.newOrdersCount,
    required super.completedOrdersCount,
    required super.rejectedOrdersCount,
    required super.lowStockProductsCount,
    required super.totalSalesAmount,
  });

  factory DashboardStatsModel.fromJson(Map<String, dynamic> json) {
    return DashboardStatsModel(
      totalProducts: json['totalProducts'] as int? ?? 0,
      totalOrders: json['totalOrders'] as int? ?? 0,
      newOrdersCount: json['newOrdersCount'] as int? ?? 0,
      completedOrdersCount: json['completedOrdersCount'] as int? ?? 0,
      rejectedOrdersCount: json['rejectedOrdersCount'] as int? ?? 0,
      lowStockProductsCount: json['lowStockProductsCount'] as int? ?? 0,
      totalSalesAmount: (json['totalSalesAmount'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalProducts': totalProducts,
      'totalOrders': totalOrders,
      'newOrdersCount': newOrdersCount,
      'completedOrdersCount': completedOrdersCount,
      'rejectedOrdersCount': rejectedOrdersCount,
      'lowStockProductsCount': lowStockProductsCount,
      'totalSalesAmount': totalSalesAmount,
    };
  }
}
