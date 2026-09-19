import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_vendor_app/core/di/dependency_injection.dart';
import 'package:souqplus_vendor_app/core/routing/routes_app.dart';
import 'package:souqplus_vendor_app/core/themes/color_manager.dart';
import 'package:souqplus_vendor_app/core/themes/font_weight_helper.dart';
import 'package:souqplus_vendor_app/core/themes/styles_manager.dart';
import 'package:souqplus_vendor_app/core/widgets/error_state_widget.dart';
import 'package:souqplus_vendor_app/core/widgets/loading_widget.dart';
import 'package:souqplus_vendor_app/features/dashboard/data/models/dashboard_stats_model.dart';
import 'package:souqplus_vendor_app/features/dashboard/presentation/cubit/dashboard_cubit.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<DashboardCubit>()..fetchDashboardStats(),
      child: Scaffold(
        backgroundColor: const Color(0xFFAFAFAF).withOpacity(0.05),
        appBar: AppBar(
          title: Text(
            'لوحة التحكم',
            style: StylesManager.font18SemiBold.copyWith(
              color: ColorManager.darkBlue,
              fontWeight: FontWeightHelper.bold,
            ),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
          actions: [
            IconButton(
              icon: Icon(Icons.storefront_rounded, color: ColorManager.primary),
              onPressed: () {
                Navigator.pushNamed(context, NamedRoutesApp.storeManagementScreen);
              },
            ),
          ],
        ),
        body: BlocBuilder<DashboardCubit, DashboardState>(
          builder: (context, state) {
            if (state is DashboardLoading) {
              return const LoadingWidget();
            } else if (state is DashboardError) {
              return ErrorStateWidget(
                message: state.message,
                onRetry: () => context.read<DashboardCubit>().fetchDashboardStats(),
              );
            } else if (state is DashboardLoaded) {
              final stats = state.stats;
              return RefreshIndicator(
                onRefresh: () => context.read<DashboardCubit>().fetchDashboardStats(),
                color: ColorManager.primary,
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(16.w),
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Store Welcome Banner
                      _buildWelcomeHeader(),
                      SizedBox(height: 16.h),

                      // Low Stock Alert Banner (if any)
                      if (stats.lowStockProductsCount > 0)
                        _buildLowStockAlert(stats.lowStockProductsCount),

                      SizedBox(height: 16.h),

                      // Stats Grid Header
                      Text(
                        'إحصائيات اليوم',
                        style: StylesManager.font16Medium.copyWith(
                          color: ColorManager.darkBlue,
                          fontWeight: FontWeightHelper.bold,
                        ),
                      ),
                      SizedBox(height: 12.h),

                      // Stats Grid
                      GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 2,
                        crossAxisSpacing: 12.w,
                        mainAxisSpacing: 12.h,
                        childAspectRatio: 1.3,
                        children: [
                          _buildStatCard(
                            title: 'إجمالي المنتجات',
                            value: '${stats.totalProducts}',
                            icon: Icons.inventory_2_rounded,
                            color: const Color(0xFF2196F3),
                          ),
                          _buildStatCard(
                            title: 'الطلبات الجديدة',
                            value: '${stats.newOrdersCount}',
                            icon: Icons.new_releases_rounded,
                            color: const Color(0xFFFF9800),
                          ),
                          _buildStatCard(
                            title: 'الطلبات المكتملة',
                            value: '${stats.completedOrdersCount}',
                            icon: Icons.check_circle_rounded,
                            color: const Color(0xFF4CAF50),
                          ),
                          _buildStatCard(
                            title: 'إجمالي المبيعات',
                            value: '${stats.totalSalesAmount.toStringAsFixed(0)} ر.س',
                            icon: Icons.payments_rounded,
                            color: ColorManager.primary,
                          ),
                        ],
                      ),
                      SizedBox(height: 24.h),

                      // Quick Actions
                      Text(
                        'الإجراءات السريعة',
                        style: StylesManager.font16Medium.copyWith(
                          color: ColorManager.darkBlue,
                          fontWeight: FontWeightHelper.bold,
                        ),
                      ),
                      SizedBox(height: 12.h),

                      Row(
                        children: [
                          Expanded(
                            child: _buildQuickActionButton(
                              context,
                              title: 'إضافة منتج',
                              icon: Icons.add_box_rounded,
                              color: ColorManager.primary,
                              onTap: () {
                                Navigator.pushNamed(context, NamedRoutesApp.addProductScreen);
                              },
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: _buildQuickActionButton(
                              context,
                              title: 'إدارة المتجر',
                              icon: Icons.store_rounded,
                              color: ColorManager.darkBlue,
                              onTap: () {
                                Navigator.pushNamed(context, NamedRoutesApp.storeManagementScreen);
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildWelcomeHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            ColorManager.primary,
            ColorManager.primary.withOpacity(0.85),
          ],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: ColorManager.primary.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'مرحباً بك مجدداً 👋',
            style: StylesManager.font14Medium.copyWith(
              color: Colors.white70,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'متجر التميز للبرمجيات والمنتجات',
            style: StylesManager.font18SemiBold.copyWith(
              color: Colors.white,
              fontWeight: FontWeightHelper.bold,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'تابع مبيعاتك وطلباتك بمرونة وسهولة.',
            style: StylesManager.font12Regular.copyWith(
              color: Colors.white.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLowStockAlert(int count) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3E0),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xFFFFB74D)),
      ),
      child: Row(
        children: [
          Icon(Icons.warning_amber_rounded, color: const Color(0xFFF57C00), size: 28.sp),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              'تنبيه: لديك $count منتج منخفض المخزون قارب على النفاد!',
              style: StylesManager.font14Medium.copyWith(
                color: const Color(0xFFE65100),
                fontWeight: FontWeightHelper.semiBold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(icon, color: color, size: 22.sp),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: StylesManager.font18SemiBold.copyWith(
                  color: ColorManager.darkBlue,
                  fontWeight: FontWeightHelper.bold,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                title,
                style: StylesManager.font12Regular.copyWith(
                  color: ColorManager.gray,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionButton(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 12.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: color.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 22.sp),
            SizedBox(width: 8.w),
            Text(
              title,
              style: StylesManager.font14Medium.copyWith(
                color: color,
                fontWeight: FontWeightHelper.semiBold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
