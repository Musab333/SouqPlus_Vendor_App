import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_vendor_app/core/routing/routes_app.dart';
import 'package:souqplus_vendor_app/core/themes/color_manager.dart';
import 'package:souqplus_vendor_app/core/themes/font_weight_helper.dart';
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
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthCubit(),
      child: Scaffold(
        backgroundColor: ColorsManager.whiteColor,
        body: SafeArea(
          child: BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              switch (state) {
                case AuthSuccess():
                  AppMessage.showSuccessDialog(
                    context,
                    message: 'تم إنشاء حسابك بنجاح!',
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
                        title: 'إنشاء حساب جديد',
                        subtitle: 'أنشئ حسابك وابدأ التسوق مع سوق بلس',
                      ),

                      // Full name
                      TextFieldCustum(
                        controller: _nameController,
                        hintText: 'الاسم الكامل',
                        keyboardType: TextInputType.name,
                        prefixIcon: Icon(
                          Icons.person_outline_rounded,
                          color: ColorsManager.lightGrayColor,
                          size: 22.sp,
                        ),
                        validator: AppValidator.fullName,
                      ),
                      SizedBox(height: 14.h),

                      // Email
                      TextFieldCustum(
                        controller: _emailController,
                        hintText: 'البريد الإلكتروني',
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: Icon(
                          Icons.email_outlined,
                          color: ColorsManager.lightGrayColor,
                          size: 22.sp,
                        ),
                        validator: AppValidator.email,
                      ),
                      SizedBox(height: 14.h),

                      // Phone
                      TextFieldCustum(
                        controller: _phoneController,
                        hintText: 'رقم الهاتف',
                        keyboardType: TextInputType.phone,
                        prefixIcon: Icon(
                          Icons.phone_outlined,
                          color: ColorsManager.lightGrayColor,
                          size: 22.sp,
                        ),
                        validator: AppValidator.phone,
                      ),
                      SizedBox(height: 14.h),

                      // Password
                      TextFieldCustum(
                        controller: _passwordController,
                        hintText: 'كلمة المرور',
                        obscureText: _obscurePassword,
                        keyboardType: TextInputType.visiblePassword,
                        prefixIcon: Icon(
                          Icons.lock_outline_rounded,
                          color: ColorsManager.lightGrayColor,
                          size: 22.sp,
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: ColorsManager.lightGrayColor,
                            size: 22.sp,
                          ),
                          onPressed: () {
                            setState(() => _obscurePassword = !_obscurePassword);
                          },
                        ),
                        validator: AppValidator.password,
                      ),
                      SizedBox(height: 14.h),

                      // Confirm password
                      TextFieldCustum(
                        controller: _confirmPasswordController,
                        hintText: 'تأكيد كلمة المرور',
                        obscureText: _obscureConfirmPassword,
                        keyboardType: TextInputType.visiblePassword,
                        prefixIcon: Icon(
                          Icons.lock_outline_rounded,
                          color: ColorsManager.lightGrayColor,
                          size: 22.sp,
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscureConfirmPassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: ColorsManager.lightGrayColor,
                            size: 22.sp,
                          ),
                          onPressed: () {
                            setState(() =>
                                _obscureConfirmPassword = !_obscureConfirmPassword);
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
                              textButton: 'إنشاء حساب',
                              onPressed: _handleRegister,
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

  void _handleRegister() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthCubit>().register(
            name: _nameController.text.trim(),
            email: _emailController.text.trim(),
            phone: _phoneController.text.trim(),
            password: _passwordController.text,
          );
    }
  }
}
