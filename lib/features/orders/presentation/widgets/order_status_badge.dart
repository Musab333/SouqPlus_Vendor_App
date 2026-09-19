import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_vendor_app/core/themes/font_weight_helper.dart';
import 'package:souqplus_vendor_app/core/themes/styles_manager.dart';

class OrderStatusBadge extends StatelessWidget {
  final String status;

  const OrderStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    Color bgColor;
    String text;

    switch (status) {
      case 'new':
        color = const Color(0xFFF57C00);
        bgColor = const Color(0xFFFFF3E0);
        text = 'جديد';
        break;
      case 'accepted':
        color = const Color(0xFF1976D2);
        bgColor = const Color(0xFFE3F2FD);
        text = 'مقبول';
        break;
      case 'in_prep':
        color = const Color(0xFF7B1FA2);
        bgColor = const Color(0xFFF3E5F5);
        text = 'قيد التجهيز';
        break;
      case 'ready':
        color = const Color(0xFF00796B);
        bgColor = const Color(0xFFE0F2F1);
        text = 'جاهز للتسليم';
        break;
      case 'completed':
        color = const Color(0xFF388E3C);
        bgColor = const Color(0xFFE8F5E9);
        text = 'مكتمل';
        break;
      case 'rejected':
        color = const Color(0xFFD32F2F);
        bgColor = const Color(0xFFFFEBEE);
        text = 'مرفوض';
        break;
      default:
        color = Colors.grey;
        bgColor = Colors.grey.shade100;
        text = status;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Text(
        text,
        style: StylesManager.font12Medium.copyWith(
          color: color,
          fontWeight: FontWeightHelper.bold,
        ),
      ),
    );
  }
}
