import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_vendor_app/core/di/dependency_injection.dart';
import 'package:souqplus_vendor_app/core/themes/color_manager.dart';
import 'package:souqplus_vendor_app/core/themes/font_weight_helper.dart';
import 'package:souqplus_vendor_app/core/themes/styles_manager.dart';
import 'package:souqplus_vendor_app/core/widgets/confirm_dialog.dart';
import 'package:souqplus_vendor_app/features/orders/data/models/order_model.dart';
import 'package:souqplus_vendor_app/features/orders/presentation/cubit/order_cubit.dart';
import 'package:souqplus_vendor_app/features/orders/presentation/widgets/order_status_badge.dart';

class OrderDetailsScreen extends StatelessWidget {
  final OrderEntity order;

  const OrderDetailsScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<OrderCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'تفاصيل الطلب ${order.orderNumber}',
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
              Navigator.pop(context, true);
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Status Header Card
                  Card(
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      side: BorderSide(color: ColorManager.lightGray),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'حالة الطلب الحالية',
                                style: StylesManager.font12Regular.copyWith(
                                  color: ColorManager.gray,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                order.statusArabic,
                                style: StylesManager.font16Bold.copyWith(
                                  color: ColorManager.darkBlue,
                                ),
                              ),
                            ],
                          ),
                          OrderStatusBadge(status: order.status),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),

                  // Customer Details Section
                  Text(
                    'بيانات العميل والتوصيل',
                    style: StylesManager.font16Medium.copyWith(
                      color: ColorManager.darkBlue,
                      fontWeight: FontWeightHelper.bold,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Card(
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      side: BorderSide(color: ColorManager.lightGray),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Column(
                        children: [
                          _buildDetailRow(Icons.person_rounded, 'اسم العميل', order.customerName),
                          SizedBox(height: 12.h),
                          _buildDetailRow(Icons.phone_rounded, 'رقم الهاتف', order.customerPhone),
                          SizedBox(height: 12.h),
                          _buildDetailRow(Icons.location_on_rounded, 'عنوان التوصيل', order.shippingAddress),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),

                  // Order Items Breakdown
                  Text(
                    'المنتجات المطلوبة',
                    style: StylesManager.font16Medium.copyWith(
                      color: ColorManager.darkBlue,
                      fontWeight: FontWeightHelper.bold,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Card(
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      side: BorderSide(color: ColorManager.lightGray),
                    ),
                    child: ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: order.items.length,
                      separatorBuilder: (_, __) => const Divider(height: 1),
                      itemBuilder: (context, index) {
                        final item = order.items[index];
                        return ListTile(
                          title: Text(
                            item.productName,
                            style: StylesManager.font14Medium.copyWith(
                              color: ColorManager.darkBlue,
                              fontWeight: FontWeightHelper.semiBold,
                            ),
                          ),
                          subtitle: Text(
                            '${item.price.toStringAsFixed(0)} ر.س × ${item.quantity}',
                            style: StylesManager.font12Regular.copyWith(
                              color: ColorManager.gray,
                            ),
                          ),
                          trailing: Text(
                            '${item.totalPrice.toStringAsFixed(0)} ر.س',
                            style: StylesManager.font14SemiBold.copyWith(
                              color: ColorManager.primary,
                              fontWeight: FontWeightHelper.bold,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 16.h),

                  // Price Summary Card
                  Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: ColorManager.primary.withOpacity(0.06),
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: ColorManager.primary.withOpacity(0.2)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'المبلغ الإجمالي كلياً',
                          style: StylesManager.font16Medium.copyWith(
                            color: ColorManager.darkBlue,
                            fontWeight: FontWeightHelper.bold,
                          ),
                        ),
                        Text(
                          '${order.totalPrice.toStringAsFixed(0)} ر.س',
                          style: StylesManager.font20Bold.copyWith(
                            color: ColorManager.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 28.h),

                  // Action Buttons according to current order status
                  if (order.status == 'new') ...[
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () async {
                              final confirm = await ConfirmDialog.show(
                                context,
                                title: 'رفض الطلب',
                                content: 'هل أنت متأكد من رفض الطلب؟',
                                confirmText: 'رفض',
                                confirmColor: ColorManager.coralRed,
                                icon: Icons.highlight_off_rounded,
                              );
                              if (confirm == true) {
                                context.read<OrderCubit>().rejectOrder(order.id);
                              }
                            },
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: ColorsManager.discountColor),
                              padding: EdgeInsets.symmetric(vertical: 14.h),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                            ),
                            child: Text(
                              'رفض الطلب',
                              style: StylesManager.font14Medium.copyWith(
                                color: ColorManager.coralRed,
                                fontWeight: FontWeightHelper.bold,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              context.read<OrderCubit>().acceptOrder(order.id);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: ColorManager.primary,
                              padding: EdgeInsets.symmetric(vertical: 14.h),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                            ),
                            child: Text(
                              'قبول الطلب',
                              style: StylesManager.font14Medium.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeightHelper.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ] else if (order.status == 'accepted') ...[
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          context.read<OrderCubit>().updateOrderStatus(order.id, 'in_prep');
                        },
                        icon: const Icon(Icons.soup_kitchen_rounded, color: Colors.white),
                        label: Text(
                          'البدء في تجهيز الطلب',
                          style: StylesManager.font14Medium.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeightHelper.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF7B1FA2),
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                        ),
                      ),
                    ),
                  ] else if (order.status == 'in_prep') ...[
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          context.read<OrderCubit>().updateOrderStatus(order.id, 'ready');
                        },
                        icon: const Icon(Icons.local_shipping_rounded, color: Colors.white),
                        label: Text(
                          'تحديد الطلب جاهز للتسليم',
                          style: StylesManager.font14Medium.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeightHelper.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00796B),
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                        ),
                      ),
                    ),
                  ] else if (order.status == 'ready') ...[
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          context.read<OrderCubit>().updateOrderStatus(order.id, 'completed');
                        },
                        icon: const Icon(Icons.check_circle_rounded, color: Colors.white),
                        label: Text(
                          'إكمال الطلب بنجاح',
                          style: StylesManager.font14Medium.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeightHelper.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF388E3C),
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: ColorManager.primary, size: 20.sp),
        SizedBox(width: 10.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: StylesManager.font12Regular.copyWith(
                color: ColorManager.gray,
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              value,
              style: StylesManager.font14Medium.copyWith(
                color: ColorManager.darkBlue,
                fontWeight: FontWeightHelper.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
