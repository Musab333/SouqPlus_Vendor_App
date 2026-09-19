import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_vendor_app/core/themes/color_manager.dart';
import 'package:souqplus_vendor_app/core/themes/font_weight_helper.dart';
import 'package:souqplus_vendor_app/core/themes/styles_manager.dart';
import 'package:souqplus_vendor_app/features/products/data/models/product_model.dart';

class ProductCardWidget extends StatelessWidget {
  final ProductEntity product;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ProductCardWidget({
    super.key,
    required this.product,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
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
          padding: EdgeInsets.all(12.w),
          child: Row(
            children: [
              // Image Thumbnail / Placeholder
              Container(
                width: 72.w,
                height: 72.w,
                decoration: BoxDecoration(
                  color: ColorManager.primary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: product.imageUrl != null
                    ? Image.network(product.imageUrl!, fit: BoxFit.cover)
                    : Icon(
                        Icons.image_outlined,
                        color: ColorManager.primary,
                        size: 32.sp,
                      ),
              ),
              SizedBox(width: 12.w),

              // Product Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: StylesManager.font14Medium.copyWith(
                        color: ColorManager.darkBlue,
                        fontWeight: FontWeightHelper.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Text(
                          '${product.price.toStringAsFixed(0)} ر.س',
                          style: StylesManager.font14SemiBold.copyWith(
                            color: ColorManager.primary,
                            fontWeight: FontWeightHelper.bold,
                          ),
                        ),
                        if (product.discountPrice != null) ...[
                          SizedBox(width: 8.w),
                          Text(
                            '${product.discountPrice!.toStringAsFixed(0)} ر.س',
                            style: StylesManager.font12Regular.copyWith(
                              color: ColorManager.gray,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ],
                    ),
                    SizedBox(height: 6.h),
                    Row(
                      children: [
                        // Quantity & Stock Status
                        _buildStockBadge(),
                        SizedBox(width: 8.w),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 6.w,
                            vertical: 2.h,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                          child: Text(
                            product.category,
                            style: StylesManager.font12Regular.copyWith(
                              color: ColorManager.gray,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Actions Menu
              PopupMenuButton<String>(
                onSelected: (val) {
                  if (val == 'edit') onEdit();
                  if (val == 'delete') onDelete();
                },
                icon: const Icon(
                  Icons.more_vert_rounded,
                  color: ColorsManager.lightGrayColor,
                ),
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'edit',
                    child: Row(
                      children: [
                        Icon(
                          Icons.edit_rounded,
                          color: ColorsManager.mainColor,
                          size: 18,
                        ),
                        SizedBox(width: 8),
                        Text('تعديل'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(
                          Icons.delete_rounded,
                          color: ColorsManager.discountColor,
                          size: 18,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'حذف',
                          style: TextStyle(color: ColorsManager.discountColor),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStockBadge() {
    if (product.isOutOfStock) {
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
        decoration: BoxDecoration(
          color: ColorManager.coralRed.withOpacity(0.1),
          borderRadius: BorderRadius.circular(6.r),
        ),
        child: Text(
          'نفذت الكمية',
          style: StylesManager.font12Regular.copyWith(
            color: ColorManager.coralRed,
            fontWeight: FontWeightHelper.medium,
          ),
        ),
      );
    } else if (product.isLowStock) {
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF3E0),
          borderRadius: BorderRadius.circular(6.r),
        ),
        child: Text(
          'المتبقي: ${product.quantity}',
          style: StylesManager.font12Regular.copyWith(
            color: const Color(0xFFE65100),
            fontWeight: FontWeightHelper.medium,
          ),
        ),
      );
    } else {
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
        decoration: BoxDecoration(
          color: const Color(0xFFE8F5E9),
          borderRadius: BorderRadius.circular(6.r),
        ),
        child: Text(
          'المخزون: ${product.quantity}',
          style: StylesManager.font12Regular.copyWith(
            color: const Color(0xFF2E7D32),
            fontWeight: FontWeightHelper.medium,
          ),
        ),
      );
    }
  }
}
