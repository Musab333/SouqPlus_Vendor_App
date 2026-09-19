import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_vendor_app/core/di/dependency_injection.dart';
import 'package:souqplus_vendor_app/core/themes/color_manager.dart';
import 'package:souqplus_vendor_app/core/themes/font_weight_helper.dart';
import 'package:souqplus_vendor_app/core/themes/styles_manager.dart';
import 'package:souqplus_vendor_app/core/widgets/empty_state_widget.dart';
import 'package:souqplus_vendor_app/core/widgets/error_state_widget.dart';
import 'package:souqplus_vendor_app/core/widgets/loading_widget.dart';
import 'package:souqplus_vendor_app/features/notifications/presentation/cubit/notification_cubit.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<NotificationCubit>()..fetchNotifications(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'الإشعارات',
            style: StylesManager.font18SemiBold.copyWith(
              color: ColorsManager.blackColor,
              fontWeight: FontWeightHelper.bold,
            ),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
        ),
        body: BlocBuilder<NotificationCubit, NotificationState>(
          builder: (context, state) {
            if (state is NotificationLoading) {
              return const LoadingWidget();
            } else if (state is NotificationError) {
              return ErrorStateWidget(
                message: state.message,
                onRetry: () =>
                    context.read<NotificationCubit>().fetchNotifications(),
              );
            } else if (state is NotificationLoaded) {
              if (state.notifications.isEmpty) {
                return EmptyStateWidget(
                  title: 'لا توجد إشعارات',
                  subtitle:
                      'سوف تظهر هنا الإشعارات والتنبيهات الخاصة بمتجرك والطلبات.',
                  icon: Icons.notifications_off_outlined,
                );
              }

              return RefreshIndicator(
                onRefresh: () =>
                    context.read<NotificationCubit>().fetchNotifications(),
                color: ColorsManager.mainColor,
                child: ListView.separated(
                  padding: EdgeInsets.all(16.w),
                  itemCount: state.notifications.length,
                  separatorBuilder: (_, __) => SizedBox(height: 10.h),
                  itemBuilder: (context, index) {
                    final notif = state.notifications[index];
                    return Container(
                      padding: EdgeInsets.all(14.w),
                      decoration: BoxDecoration(
                        color: notif.isRead
                            ? Colors.white
                            : ColorsManager.mainColor.withOpacity(0.04),
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: notif.isRead
                              ? Colors.grey.withOpacity(0.15)
                              : ColorsManager.mainColor.withOpacity(0.3),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.all(10.w),
                            decoration: BoxDecoration(
                              color: _getIconBgColor(notif.type),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              _getIcon(notif.type),
                              color: _getIconColor(notif.type),
                              size: 20.sp,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  notif.title,
                                  style: StylesManager.font14Medium.copyWith(
                                    color: ColorsManager.blackColor,
                                    fontWeight: FontWeightHelper.bold,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  notif.message,
                                  style: StylesManager.font12Regular.copyWith(
                                    color: ColorsManager.lightGrayColor,
                                    height: 1.4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  IconData _getIcon(String? type) {
    switch (type) {
      case 'order':
        return Icons.shopping_bag_rounded;
      case 'stock':
        return Icons.warning_amber_rounded;
      default:
        return Icons.notifications_rounded;
    }
  }

  Color _getIconColor(String? type) {
    switch (type) {
      case 'order':
        return ColorsManager.mainColor;
      case 'stock':
        return const Color(0xFFF57C00);
      default:
        return ColorsManager.blackColor;
    }
  }

  Color _getIconBgColor(String? type) {
    return _getIconColor(type).withOpacity(0.12);
  }
}
