import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_vendor_app/core/di/dependency_injection.dart';
import 'package:souqplus_vendor_app/core/routing/routes_app.dart';
import 'package:souqplus_vendor_app/core/themes/color_manager.dart';
import 'package:souqplus_vendor_app/core/themes/font_weight_helper.dart';
import 'package:souqplus_vendor_app/core/themes/styles_manager.dart';
import 'package:souqplus_vendor_app/core/widgets/confirm_dialog.dart';

import 'package:souqplus_vendor_app/features/products/data/models/product_model.dart';
import 'package:souqplus_vendor_app/features/products/presentation/cubit/product_cubit.dart';

class ProductDetailsScreen extends StatelessWidget {
  final ProductEntity product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ProductCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'تفاصيل المنتج',
            style: StylesManager.font18SemiBold.copyWith(
              color: ColorManager.darkBlue,
              fontWeight: FontWeightHelper.bold,
            ),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
          actions: [
            Builder(
              builder: (cubitContext) => IconButton(
                icon: const Icon(
                  Icons.edit_rounded,
                  color: ColorsManager.mainColor,
                ),
                onPressed: () async {
                  final result = await Navigator.pushNamed(
                    context,
                    NamedRoutesApp.editProductScreen,
                    arguments: {'product': product},
                  );
                  if (result == true) {
                    Navigator.pop(context, true);
                  }
                },
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Hero Image
              Container(
                width: double.infinity,
                height: 220.h,
                decoration: BoxDecoration(
                  color: ColorManager.primary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: product.imageUrl != null
                    ? Image.network(product.imageUrl!, fit: BoxFit.cover)
                    : Icon(
                        Icons.inventory_2_rounded,
                        color: ColorManager.primary,
                        size: 72.sp,
                      ),
              ),
              SizedBox(height: 20.h),

              // Title & Category
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      product.name,
                      style: StylesManager.font18SemiBold.copyWith(
                        color: ColorManager.darkBlue,
                        fontWeight: FontWeightHelper.bold,
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: ColorManager.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Text(
                      product.category,
                      style: StylesManager.font12Medium.copyWith(
                        color: ColorManager.primary,
                        fontWeight: FontWeightHelper.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),

              // Price
              Row(
                children: [
                  Text(
                    '${product.price.toStringAsFixed(0)} ر.س',
                    style: StylesManager.font20Bold.copyWith(
                      color: ColorManager.primary,
                    ),
                  ),
                  if (product.discountPrice != null) ...[
                    SizedBox(width: 12.w),
                    Text(
                      '${product.discountPrice!.toStringAsFixed(0)} ر.س',
                      style: StylesManager.font14Regular.copyWith(
                        color: ColorManager.gray,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ],
              ),
              SizedBox(height: 20.h),

              // Stock Status Info Card
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  side: BorderSide(color: ColorManager.lightGray),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildMetaTile(
                        'الكمية الحالية',
                        '${product.quantity}',
                        Icons.inventory,
                      ),
                      _buildMetaTile(
                        'حالة التوفر',
                        product.isAvailable ? 'متوفر' : 'غير متوفر',
                        Icons.check_circle_outline,
                      ),
                      if (product.sku != null)
                        _buildMetaTile('SKU', product.sku!, Icons.qr_code),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20.h),

              // Description Title & Body
              Text(
                'الوصف والتفاصيل',
                style: StylesManager.font16Medium.copyWith(
                  color: ColorManager.darkBlue,
                  fontWeight: FontWeightHelper.bold,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                product.description.isEmpty
                    ? 'لا يوجد وصف مضاف لهذا المنتج.'
                    : product.description,
                style: StylesManager.font14Regular.copyWith(
                  color: ColorManager.gray,
                  height: 1.5,
                ),
              ),
              SizedBox(height: 32.h),

              // Delete Button
              Builder(
                builder: (cubitContext) => SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      final confirm = await ConfirmDialog.show(
                        context,
                        title: 'حذف المنتج',
                        content: 'هل أنت متأكد من حذف هذا المنتج؟',
                        confirmText: 'حذف',
                        confirmColor: ColorManager.coralRed,
                        icon: Icons.delete_outline_rounded,
                      );
                      if (confirm == true) {
                        cubitContext.read<ProductCubit>().deleteProduct(
                          product.id,
                        );
                        Navigator.pop(context, true);
                      }
                    },
                    icon: const Icon(
                      Icons.delete_rounded,
                      color: ColorsManager.discountColor,
                    ),
                    label: Text(
                      'حذف هذا المنتج',
                      style: StylesManager.font14Medium.copyWith(
                        color: ColorManager.coralRed,
                        fontWeight: FontWeightHelper.bold,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(
                        color: ColorsManager.discountColor,
                      ),
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetaTile(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: ColorManager.primary, size: 22.sp),
        SizedBox(height: 4.h),
        Text(
          value,
          style: StylesManager.font14Medium.copyWith(
            color: ColorManager.darkBlue,
            fontWeight: FontWeightHelper.bold,
          ),
        ),
        SizedBox(height: 2.h),
        Text(
          label,
          style: StylesManager.font12Regular.copyWith(color: ColorManager.gray),
        ),
      ],
    );
  }
}
