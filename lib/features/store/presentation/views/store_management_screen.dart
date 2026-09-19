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
import 'package:souqplus_vendor_app/core/widgets/error_state_widget.dart';
import 'package:souqplus_vendor_app/core/widgets/loading_widget.dart';
import 'package:souqplus_vendor_app/features/store/data/models/store_model.dart';
import 'package:souqplus_vendor_app/features/store/presentation/cubit/store_cubit.dart';

class StoreManagementScreen extends StatefulWidget {
  const StoreManagementScreen({super.key});

  @override
  State<StoreManagementScreen> createState() => _StoreManagementScreenState();
}

class _StoreManagementScreenState extends State<StoreManagementScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _storeNameController;
  late TextEditingController _ownerNameController;
  late TextEditingController _phoneController;
  late TextEditingController _cityController;
  late TextEditingController _addressController;
  late TextEditingController _descriptionController;
  late TextEditingController _deliveryFeeController;

  bool _hasDelivery = true;
  bool _isOpen = true;

  @override
  void initState() {
    super.initState();
    _storeNameController = TextEditingController();
    _ownerNameController = TextEditingController();
    _phoneController = TextEditingController();
    _cityController = TextEditingController();
    _addressController = TextEditingController();
    _descriptionController = TextEditingController();
    _deliveryFeeController = TextEditingController();
  }

  @override
  void dispose() {
    _storeNameController.dispose();
    _ownerNameController.dispose();
    _phoneController.dispose();
    _cityController.dispose();
    _addressController.dispose();
    _descriptionController.dispose();
    _deliveryFeeController.dispose();
    super.dispose();
  }

  void _populateData(StoreEntity store) {
    _storeNameController.text = store.storeName;
    _ownerNameController.text = store.ownerName;
    _phoneController.text = store.phone;
    _cityController.text = store.city;
    _addressController.text = store.address ?? '';
    _descriptionController.text = store.description ?? '';
    _deliveryFeeController.text = store.deliveryFee.toStringAsFixed(0);
    _hasDelivery = store.hasDelivery;
    _isOpen = store.isOpen;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<StoreCubit>()..fetchStore(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'إدارة المتجر',
            style: StylesManager.font18SemiBold.copyWith(
              color: ColorManager.darkBlue,
              fontWeight: FontWeightHelper.bold,
            ),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
        ),
        body: BlocConsumer<StoreCubit, StoreState>(
          listener: (context, state) {
            if (state is StoreLoaded) {
              _populateData(state.store);
            } else if (state is StoreUpdateSuccess) {
              _populateData(state.store);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('تم تحديث بيانات المتجر بنجاح'),
                  backgroundColor: ColorManager.primary,
                ),
              );
            } else if (state is StoreError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: ColorManager.coralRed,
                ),
              );
            }
          },
          builder: (context, state) {
            if (state is StoreLoading) {
              return const LoadingWidget();
            } else if (state is StoreError && state is! StoreUpdateSuccess) {
              return ErrorStateWidget(
                message: state.message,
                onRetry: () => context.read<StoreCubit>().fetchStore(),
              );
            }

            return SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Store Logo Avatar Header
                    Center(
                      child: Stack(
                        children: [
                          Container(
                            width: 100.w,
                            height: 100.w,
                            decoration: BoxDecoration(
                              color: ColorManager.primary.withOpacity(0.1),
                              shape: BoxShape.circle,
                              border: Border.all(color: ColorManager.primary, width: 2),
                            ),
                            child: Icon(
                              Icons.storefront_rounded,
                              size: 50.sp,
                              color: ColorManager.primary,
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              padding: EdgeInsets.all(6.w),
                              decoration: BoxDecoration(
                                color: ColorManager.primary,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.camera_alt_rounded,
                                color: Colors.white,
                                size: 18.sp,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 24.h),

                    // Store Status Card (Open / Closed)
                    Card(
                      elevation: 0,
                      color: _isOpen ? ColorManager.primary.withOpacity(0.06) : Colors.grey.withOpacity(0.1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        side: BorderSide(
                          color: _isOpen ? ColorManager.primary : Colors.grey,
                        ),
                      ),
                      child: SwitchListTile(
                        value: _isOpen,
                        onChanged: (val) => setState(() => _isOpen = val),
                        activeColor: ColorManager.primary,
                        title: Text(
                          _isOpen ? 'المتجر مفتوح الآن (يستقبل طلبات)' : 'المتجر مغلق حالياً',
                          style: StylesManager.font14Medium.copyWith(
                            color: ColorManager.darkBlue,
                            fontWeight: FontWeightHelper.semiBold,
                          ),
                        ),
                        subtitle: Text(
                          _isOpen ? 'يمكن للعملاء مشاهدة المنتجات والطلب' : 'لن يتمكن العملاء من إنشاء طلبات جديدة',
                          style: StylesManager.font12Regular.copyWith(
                            color: ColorManager.gray,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 16.h),

                    // Store Name
                    TextFieldCustum(
                      controller: _storeNameController,
                      hintText: 'اسم المتجر',
                      prefixIcon: const Icon(Icons.store_rounded),
                      validator: (val) => AppValidator.storeName(val),
                    ),
                    SizedBox(height: 16.h),

                    // Owner Name
                    TextFieldCustum(
                      controller: _ownerNameController,
                      hintText: 'اسم صاحب المتجر',
                      prefixIcon: const Icon(Icons.person_rounded),
                      validator: (val) => AppValidator.requiredField(val, fieldName: 'اسم صاحب المتجر'),
                    ),
                    SizedBox(height: 16.h),

                    // Phone
                    TextFieldCustum(
                      controller: _phoneController,
                      hintText: 'رقم الهاتف',
                      prefixIcon: const Icon(Icons.phone_rounded),
                      keyboardType: TextInputType.phone,
                      validator: (val) => AppValidator.phone(val),
                    ),
                    SizedBox(height: 16.h),

                    // City & Address
                    Row(
                      children: [
                        Expanded(
                          child: TextFieldCustum(
                            controller: _cityController,
                            hintText: 'المدينة',
                            prefixIcon: const Icon(Icons.location_city_rounded),
                            validator: (val) => AppValidator.city(val),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: TextFieldCustum(
                            controller: _addressController,
                            hintText: 'العنوان',
                            prefixIcon: const Icon(Icons.place_rounded),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),

                    // Description
                    TextFieldCustum(
                      controller: _descriptionController,
                      hintText: 'وصف المتجر والخدمات المقدمة',
                      prefixIcon: const Icon(Icons.description_rounded),
                      //maxLines: 3,
                    ),
                    SizedBox(height: 20.h),

                    // Delivery Settings Card
                    Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        side: BorderSide(color: ColorManager.lightGray),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(12.w),
                        child: Column(
                          children: [
                            SwitchListTile(
                              value: _hasDelivery,
                              onChanged: (val) => setState(() => _hasDelivery = val),
                              activeColor: ColorManager.primary,
                              title: Text(
                                'خدمة التوصيل متوفرة',
                                style: StylesManager.font14Medium.copyWith(
                                  color: ColorManager.darkBlue,
                                  fontWeight: FontWeightHelper.semiBold,
                                ),
                              ),
                              contentPadding: EdgeInsets.zero,
                            ),
                            if (_hasDelivery) ...[
                              SizedBox(height: 8.h),
                              TextFieldCustum(
                                controller: _deliveryFeeController,
                                hintText: 'رسوم التوصيل (ر.س)',
                                prefixIcon: const Icon(Icons.local_shipping_rounded),
                                keyboardType: TextInputType.number,
                                validator: (val) => AppValidator.price(val),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 28.h),

                    // Save Button
                    ButtonCustum(
                      textButton: state is StoreUpdating ? 'جاري الحفظ...' : 'حفظ التغييرات',
                      onPressed: state is StoreUpdating
                          ? null
                          : () {
                              if (_formKey.currentState!.validate()) {
                                context.read<StoreCubit>().updateStore({
                                  'store_name': _storeNameController.text.trim(),
                                  'owner_name': _ownerNameController.text.trim(),
                                  'phone': _phoneController.text.trim(),
                                  'city': _cityController.text.trim(),
                                  'address': _addressController.text.trim(),
                                  'description': _descriptionController.text.trim(),
                                  'has_delivery': _hasDelivery,
                                  'delivery_fee': double.tryParse(_deliveryFeeController.text) ?? 15.0,
                                  'is_open': _isOpen,
                                });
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
