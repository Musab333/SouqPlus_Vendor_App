import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_vendor_app/core/di/dependency_injection.dart';
import 'package:souqplus_vendor_app/core/themes/color_manager.dart';
import 'package:souqplus_vendor_app/core/themes/font_weight_helper.dart';
import 'package:souqplus_vendor_app/core/themes/styles_manager.dart';
import 'package:souqplus_vendor_app/core/utils/app_validator.dart';
import 'package:souqplus_vendor_app/core/widgets/ButtonCustum.dart';
import 'package:souqplus_vendor_app/core/widgets/TextFieldCustum.dart';
import 'package:souqplus_vendor_app/features/products/data/models/product_model.dart';
import 'package:souqplus_vendor_app/features/products/presentation/cubit/product_cubit.dart';

class AddEditProductScreen extends StatefulWidget {
  final ProductEntity? product;
  const AddEditProductScreen({super.key, this.product});

  @override
  State<AddEditProductScreen> createState() => _AddEditProductScreenState();
}

class _AddEditProductScreenState extends State<AddEditProductScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _priceController;
  late TextEditingController _discountPriceController;
  late TextEditingController _quantityController;
  late TextEditingController _categoryController;
  late TextEditingController _skuController;
  late TextEditingController _descriptionController;

  bool _isAvailable = true;

  bool get isEditing => widget.product != null;

  @override
  void initState() {
    super.initState();
    final p = widget.product;
    _nameController = TextEditingController(text: p?.name ?? '');
    _priceController = TextEditingController(
      text: p?.price.toStringAsFixed(0) ?? '',
    );
    _discountPriceController = TextEditingController(
      text: p?.discountPrice?.toStringAsFixed(0) ?? '',
    );
    _quantityController = TextEditingController(
      text: p?.quantity.toString() ?? '',
    );
    _categoryController = TextEditingController(
      text: p?.category ?? 'إلكترونيات',
    );
    _skuController = TextEditingController(text: p?.sku ?? '');
    _descriptionController = TextEditingController(text: p?.description ?? '');
    _isAvailable = p?.isAvailable ?? true;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _discountPriceController.dispose();
    _quantityController.dispose();
    _categoryController.dispose();
    _skuController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ProductCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            isEditing ? 'تعديل المنتج' : 'إضافة منتج جديد',
            style: StylesManager.font18SemiBold.copyWith(
              color: ColorManager.darkBlue,
              fontWeight: FontWeightHelper.bold,
            ),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
        ),
        body: BlocConsumer<ProductCubit, ProductState>(
          listener: (context, state) {
            if (state is ProductActionSuccess) {
              Navigator.pop(context, true);
            } else if (state is ProductError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: ColorManager.coralRed,
                ),
              );
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Image Upload Placeholder
                    Center(
                      child: Container(
                        width: double.infinity,
                        height: 140.h,
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: ColorManager.primary.withOpacity(0.4),
                            style: BorderStyle.solid,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.cloud_upload_outlined,
                              size: 44.sp,
                              color: ColorManager.primary,
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              'اضغط لاختيار صورة المنتج',
                              style: StylesManager.font14Medium.copyWith(
                                color: ColorManager.primary,
                                fontWeight: FontWeightHelper.medium,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),

                    // Availability Switch
                    SwitchListTile(
                      value: _isAvailable,
                      onChanged: (val) => setState(() => _isAvailable = val),
                      activeColor: ColorManager.primary,
                      title: Text(
                        'المنتج متوفر للبيع',
                        style: StylesManager.font14Medium.copyWith(
                          color: ColorManager.darkBlue,
                          fontWeight: FontWeightHelper.semiBold,
                        ),
                      ),
                      contentPadding: EdgeInsets.zero,
                    ),
                    SizedBox(height: 12.h),

                    // Product Name
                    TextFieldCustum(
                      controller: _nameController,
                      hintText: 'اسم المنتج',
                      prefixIcon: const Icon(Icons.shopping_bag_outlined),
                      validator: (val) => AppValidator.requiredField(
                        val,
                        fieldName: 'اسم المنتج',
                      ),
                    ),
                    SizedBox(height: 16.h),

                    // Category
                    TextFieldCustum(
                      controller: _categoryController,
                      hintText: 'التصنيف (مثال: إلكترونيات، عطور...)',
                      prefixIcon: const Icon(Icons.category_outlined),
                      validator: (val) =>
                          AppValidator.requiredField(val, fieldName: 'التصنيف'),
                    ),
                    SizedBox(height: 16.h),

                    // Price & Discount
                    Row(
                      children: [
                        Expanded(
                          child: TextFieldCustum(
                            controller: _priceController,
                            hintText: 'السعر (ر.س)',
                            prefixIcon: const Icon(Icons.attach_money_rounded),
                            keyboardType: TextInputType.number,
                            validator: (val) => AppValidator.price(val),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: TextFieldCustum(
                            controller: _discountPriceController,
                            hintText: 'سعر الخصم (اختياري)',
                            prefixIcon: const Icon(Icons.discount_outlined),
                            keyboardType: TextInputType.number,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),

                    // Quantity & SKU
                    Row(
                      children: [
                        Expanded(
                          child: TextFieldCustum(
                            controller: _quantityController,
                            hintText: 'الكمية المتوفرة',
                            prefixIcon: const Icon(Icons.numbers_rounded),
                            keyboardType: TextInputType.number,
                            validator: (val) => AppValidator.quantity(val),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: TextFieldCustum(
                            controller: _skuController,
                            hintText: 'رمز SKU (اختياري)',
                            prefixIcon: const Icon(
                              Icons.qr_code_scanner_rounded,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),

                    // Description
                    TextFieldCustum(
                      controller: _descriptionController,
                      hintText: 'وصف المنتج وتفاصيله',
                      prefixIcon: const Icon(Icons.notes_rounded),
                      //maxLines: 4,
                    ),
                    SizedBox(height: 28.h),

                    // Action Button
                    ButtonCustum(
                      textButton: state is ProductSubmitting
                          ? 'جاري الحفظ...'
                          : isEditing
                          ? 'حفظ التعديلات'
                          : 'إضافة المنتج',
                      onPressed: state is ProductSubmitting
                          ? null
                          : () {
                              if (_formKey.currentState!.validate()) {
                                final data = {
                                  'name': _nameController.text.trim(),
                                  'category': _categoryController.text.trim(),
                                  'price':
                                      double.tryParse(_priceController.text) ??
                                      0.0,
                                  'discount_price': double.tryParse(
                                    _discountPriceController.text,
                                  ),
                                  'quantity':
                                      int.tryParse(_quantityController.text) ??
                                      0,
                                  'sku': _skuController.text.trim(),
                                  'description': _descriptionController.text
                                      .trim(),
                                  'is_available': _isAvailable,
                                };

                                if (isEditing) {
                                  context.read<ProductCubit>().updateProduct(
                                    widget.product!.id,
                                    data,
                                  );
                                } else {
                                  context.read<ProductCubit>().addProduct(data);
                                }
                              }
                            },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
