import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_vendor_app/core/di/dependency_injection.dart';
import 'package:souqplus_vendor_app/core/routing/routes_app.dart';
import 'package:souqplus_vendor_app/core/themes/color_manager.dart';
import 'package:souqplus_vendor_app/core/themes/font_weight_helper.dart';
import 'package:souqplus_vendor_app/core/themes/styles_manager.dart';
import 'package:souqplus_vendor_app/core/utils/app_message.dart';
import 'package:souqplus_vendor_app/core/utils/app_validator.dart';
import 'package:souqplus_vendor_app/core/widgets/ButtonCustum.dart';
import 'package:souqplus_vendor_app/core/widgets/TextFieldCustum.dart';
import 'package:souqplus_vendor_app/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:souqplus_vendor_app/features/authentication/presentation/cubit/auth_state.dart';
import 'package:souqplus_vendor_app/features/authentication/presentation/widgets/auth_header_widget.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _storeNameController = TextEditingController();
  final _cityController = TextEditingController();
  final _addressController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _hasDelivery = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _storeNameController.dispose();
    _cityController.dispose();
    _addressController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AuthCubit>(),
      child: Scaffold(
        backgroundColor: ColorsManager.whiteColor,
        body: SafeArea(
          child: BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              switch (state) {
                case AuthSuccess():
                  AppMessage.showSuccessDialog(
                    context,
                    message: 'تم تسجيل متجرك بنجاح!',
                    onPressed: () {
                      Navigator.pushReplacementNamed(
                        context,
                        NamedRoutesApp.mainScreen,
                      );
                    },
                  );
                case AuthError(:final message):
                  AppMessage.showErrorDialog(context, message: message);
                default:
                  break;
              }
            },
            builder: (context, state) {
              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: 20.h),
                      const AuthHeaderWidget(
                        title: 'تسجيل متجر جديد',
                        subtitle:
                            'أنشئ حساب التاجر وسجل بيانات متجرك لبدء البيع',
                      ),
                      SizedBox(height: 10.h),

                      // Owner Name
                      TextFieldCustum(
                        controller: _nameController,
                        hintText: 'اسم صاحب المتجر بالكامل',
                        prefixIcon: const Icon(Icons.person_outline_rounded),
                        validator: AppValidator.fullName,
                      ),
                      SizedBox(height: 14.h),

                      // Store Name
                      TextFieldCustum(
                        controller: _storeNameController,
                        hintText: 'اسم المتجر التجارية',
                        prefixIcon: const Icon(Icons.storefront_rounded),
                        validator: AppValidator.storeName,
                      ),
                      SizedBox(height: 14.h),

                      // Email
                      TextFieldCustum(
                        controller: _emailController,
                        hintText: 'البريد الإلكتروني',
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: const Icon(Icons.email_outlined),
                        validator: AppValidator.email,
                      ),
                      SizedBox(height: 14.h),

                      // Phone
                      TextFieldCustum(
                        controller: _phoneController,
                        hintText: 'رقم الهاتف / الجوال',
                        keyboardType: TextInputType.phone,
                        prefixIcon: const Icon(Icons.phone_outlined),
                        validator: AppValidator.phone,
                      ),
                      SizedBox(height: 14.h),

                      // City & Address
                      Row(
                        children: [
                          Expanded(
                            child: TextFieldCustum(
                              controller: _cityController,
                              hintText: 'المدينة',
                              prefixIcon: const Icon(
                                Icons.location_city_rounded,
                              ),
                              validator: AppValidator.city,
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: TextFieldCustum(
                              controller: _addressController,
                              hintText: 'العنوان',
                              prefixIcon: const Icon(Icons.place_outlined),
                              validator: AppValidator.address,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 14.h),

                      // Delivery Toggle
                      SwitchListTile(
                        value: _hasDelivery,
                        onChanged: (val) => setState(() => _hasDelivery = val),
                        activeColor: ColorManager.primary,
                        title: Text(
                          'يوفر خدمة توصيل الطلبات',
                          style: StylesManager.font14Medium.copyWith(
                            color: ColorManager.darkBlue,
                            fontWeight: FontWeightHelper.semiBold,
                          ),
                        ),
                        contentPadding: EdgeInsets.zero,
                      ),
                      SizedBox(height: 14.h),

                      // Password
                      TextFieldCustum(
                        controller: _passwordController,
                        hintText: 'كلمة المرور',
                        obscureText: _obscurePassword,
                        keyboardType: TextInputType.visiblePassword,
                        prefixIcon: const Icon(Icons.lock_outline_rounded),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            size: 20.sp,
                          ),
                          onPressed: () {
                            setState(
                              () => _obscurePassword = !_obscurePassword,
                            );
                          },
                        ),
                        validator: AppValidator.password,
                      ),
                      SizedBox(height: 14.h),

                      // Confirm Password
                      TextFieldCustum(
                        controller: _confirmPasswordController,
                        hintText: 'تأكيد كلمة المرور',
                        obscureText: _obscureConfirmPassword,
                        keyboardType: TextInputType.visiblePassword,
                        prefixIcon: const Icon(Icons.lock_outline_rounded),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscureConfirmPassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            size: 20.sp,
                          ),
                          onPressed: () {
                            setState(
                              () => _obscureConfirmPassword =
                                  !_obscureConfirmPassword,
                            );
                          },
                        ),
                        validator: (value) => AppValidator.confirmPassword(
                          password: _passwordController.text,
                          confirmPassword: value,
                        ),
                      ),
                      SizedBox(height: 28.h),

                      // Register button
                      state is AuthLoading
                          ? const Center(
                              child: CircularProgressIndicator(
                                color: ColorsManager.mainColor,
                              ),
                            )
                          : ButtonCustum(
                              textButton: 'تسجيل المتجر',
                              onPressed: () {
                                if (_formKey.currentState?.validate() ??
                                    false) {
                                  context.read<AuthCubit>().register(
                                    name: _nameController.text.trim(),
                                    email: _emailController.text.trim(),
                                    phone: _phoneController.text.trim(),
                                    password: _passwordController.text,
                                    storeName: _storeNameController.text.trim(),
                                    city: _cityController.text.trim(),
                                    address: _addressController.text.trim(),
                                    hasDelivery: _hasDelivery,
                                  );
                                }
                              },
                            ),
                      SizedBox(height: 20.h),

                      // Login link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'لديك حساب بالفعل؟',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorsManager.lightGrayColor,
                            ),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text(
                              'تسجيل الدخول',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeightHelper.bold,
                                color: ColorsManager.mainColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
