import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_vendor_app/core/themes/color_manager.dart';
import 'package:souqplus_vendor_app/core/themes/font_weight_helper.dart';
import 'package:souqplus_vendor_app/core/themes/styles_manager.dart';
import 'package:souqplus_vendor_app/features/orders/data/models/order_model.dart';
import 'package:souqplus_vendor_app/features/orders/presentation/widgets/order_status_badge.dart';

class OrderCardWidget extends StatelessWidget {
  final OrderEntity order;
  final VoidCallback onTap;
  final VoidCallback? onAccept;
  final VoidCallback? onReject;

  const OrderCardWidget({
    super.key,
    required this.order,
    required this.onTap,
    this.onAccept,
    this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 12.h),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
        side: BorderSide(color: Colors.grey.withOpacity(0.15)),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.all(14.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Row: Order Number & Status Badge
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    order.orderNumber,
                    style: StylesManager.font14SemiBold.copyWith(
                      color: ColorManager.darkBlue,
                      fontWeight: FontWeightHelper.bold,
                    ),
                  ),
                  OrderStatusBadge(status: order.status),
                ],
              ),
              SizedBox(height: 10.h),

              // Customer Info & Items Count
              Row(
                children: [
                  Icon(Icons.person_outline_rounded, size: 18.sp, color: ColorManager.gray),
                  SizedBox(width: 6.w),
                  Text(
                    order.customerName,
                    style: StylesManager.font14Regular.copyWith(
                      color: ColorManager.darkBlue,
                    ),
                  ),
                  const Spacer(),
                  Icon(Icons.shopping_bag_outlined, size: 18.sp, color: ColorManager.gray),
                  SizedBox(width: 6.w),
                  Text(
                    '${order.items.length} منتجات',
                    style: StylesManager.font12Regular.copyWith(
                      color: ColorManager.gray,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              const Divider(height: 1),
              SizedBox(height: 10.h),

              // Total Price & Actions
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'إجمالي الطلب',
                        style: StylesManager.font12Regular.copyWith(
                          color: ColorManager.gray,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        '${order.totalPrice.toStringAsFixed(0)} ر.س',
                        style: StylesManager.font16Bold.copyWith(
                          color: ColorManager.primary,
                        ),
                      ),
                    ],
                  ),
                  if (order.status == 'new' && onAccept != null && onReject != null) ...[
                    Row(
                      children: [
                        OutlinedButton(
                          onPressed: onReject,
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: ColorsManager.discountColor
                            ),
                            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                          ),
                          child: Text(
                            'رفض',
                            style: StylesManager.font12Medium.copyWith(
                              color: ColorManager.coralRed,
                              fontWeight: FontWeightHelper.bold,
                            ),
                          ),
                        ),
                        SizedBox(width: 8.w),
                        ElevatedButton(
                          onPressed: onAccept,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ColorManager.primary,
                            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                          ),
                          child: Text(
                            'قبول',
                            style: StylesManager.font12Medium.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeightHelper.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ] else ...[
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 16.sp,
                      color: ColorManager.gray,
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
