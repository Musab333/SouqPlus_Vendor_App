import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_vendor_app/core/di/dependency_injection.dart';
import 'package:souqplus_vendor_app/core/routing/routes_app.dart';
import 'package:souqplus_vendor_app/core/themes/color_manager.dart';
import 'package:souqplus_vendor_app/core/themes/font_weight_helper.dart';
import 'package:souqplus_vendor_app/core/themes/styles_manager.dart';
import 'package:souqplus_vendor_app/core/widgets/confirm_dialog.dart';
import 'package:souqplus_vendor_app/core/widgets/empty_state_widget.dart';
import 'package:souqplus_vendor_app/core/widgets/error_state_widget.dart';
import 'package:souqplus_vendor_app/core/widgets/loading_widget.dart';
import 'package:souqplus_vendor_app/features/orders/presentation/cubit/order_cubit.dart';
import 'package:souqplus_vendor_app/features/orders/presentation/widgets/order_card_widget.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  String _selectedFilter = 'all';

  final List<Map<String, String>> _filters = const [
    {'key': 'all', 'label': 'الكل'},
    {'key': 'new', 'label': 'الجديدة'},
    {'key': 'accepted', 'label': 'المقبولة'},
    {'key': 'in_prep', 'label': 'قيد التجهيز'},
    {'key': 'completed', 'label': 'المكتملة'},
    {'key': 'rejected', 'label': 'المرفوضة'},
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<OrderCubit>()..fetchOrders(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'إدارة الطلبات',
            style: StylesManager.font18SemiBold.copyWith(
              color: ColorManager.darkBlue,
              fontWeight: FontWeightHelper.bold,
            ),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
        ),
        body: BlocConsumer<OrderCubit, OrderState>(
          listener: (context, state) {
            if (state is OrderActionSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: ColorManager.primary,
                ),
              );
            } else if (state is OrderError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: ColorManager.coralRed,
                ),
              );
            }
          },
          builder: (context, state) {
            return Column(
              children: [
                // Filter Tabs horizontal list
                Container(
                  height: 48.h,
                  color: Colors.white,
                  child: ListView.separated(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                    scrollDirection: Axis.horizontal,
                    itemCount: _filters.length,
                    separatorBuilder: (_, __) => SizedBox(width: 8.w),
                    itemBuilder: (context, index) {
                      final item = _filters[index];
                      final isSelected = _selectedFilter == item['key'];
                      return ChoiceChip(
                        label: Text(item['label']!),
                        selected: isSelected,
                        onSelected: (_) {
                          setState(() => _selectedFilter = item['key']!);
                          context.read<OrderCubit>().filterOrders(item['key']!);
                        },
                        selectedColor: ColorManager.primary,
                        backgroundColor: Colors.grey.shade100,
                        labelStyle: StylesManager.font12Medium.copyWith(
                          color: isSelected ? Colors.white : ColorManager.gray,
                          fontWeight: isSelected ? FontWeightHelper.bold : FontWeightHelper.regular,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                          side: BorderSide(
                            color: isSelected ? ColorManager.primary : Colors.transparent,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Orders List View
                Expanded(
                  child: _buildOrdersList(context, state),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildOrdersList(BuildContext context, OrderState state) {
    if (state is OrderLoading) {
      return const LoadingWidget();
    } else if (state is OrderError && state is! OrderActionSuccess) {
      return ErrorStateWidget(
        message: state.message,
        onRetry: () => context.read<OrderCubit>().fetchOrders(),
      );
    } else if (state is OrderLoaded) {
      if (state.orders.isEmpty) {
        return EmptyStateWidget(
          title: 'لا توجد طلبات',
          subtitle: 'لا توجد طلبات مسجلة في هذا القسم حالياً.',
          icon: Icons.receipt_long_outlined,
        );
      }

      return RefreshIndicator(
        onRefresh: () => context.read<OrderCubit>().fetchOrders(),
        color: ColorManager.primary,
        child: ListView.builder(
          padding: EdgeInsets.all(16.w),
          itemCount: state.orders.length,
          itemBuilder: (context, index) {
            final order = state.orders[index];
            return OrderCardWidget(
              order: order,
              onTap: () async {
                final result = await Navigator.pushNamed(
                  context,
                  NamedRoutesApp.orderDetailsScreen,
                  arguments: {'order': order},
                );
                if (result == true) {
                  context.read<OrderCubit>().fetchOrders();
                }
              },
              onAccept: () async {
                final confirm = await ConfirmDialog.show(
                  context,
                  title: 'قبول الطلب',
                  content: 'هل أنت متأكد من قبول الطلب ${order.orderNumber} البدء في تجهيزه؟',
                  confirmText: 'قبول',
                  confirmColor: ColorManager.primary,
                  icon: Icons.check_circle_outline_rounded,
                );
                if (confirm == true) {
                  context.read<OrderCubit>().acceptOrder(order.id);
                }
              },
              onReject: () async {
                final confirm = await ConfirmDialog.show(
                  context,
                  title: 'رفض الطلب',
                  content: 'هل أنت متأكد من رفض الطلب ${order.orderNumber}؟',
                  confirmText: 'رفض',
                  confirmColor: ColorManager.coralRed,
                  icon: Icons.highlight_off_rounded,
                );
                if (confirm == true) {
                  context.read<OrderCubit>().rejectOrder(order.id);
                }
              },
            );
          },
        ),
      );
    }
    return const SizedBox.shrink();
  }
}
