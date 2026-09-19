import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_vendor_app/core/di/dependency_injection.dart';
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

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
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
                  Navigator.pushReplacementNamed(
                    context,
                    NamedRoutesApp.mainScreen,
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
                      SizedBox(height: 30.h),
                      const AuthHeaderWidget(
                        title: 'تسجيل دخول التاجر',
                        subtitle: 'سجل دخولك لمتابعة إدارة متجرك في سوق بلس',
                      ),

                      // Email / Phone field
                      TextFieldCustum(
                        controller: _identifierController,
                        hintText: 'البريد الإلكتروني أو رقم الهاتف',
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: Icon(
                          Icons.person_outline_rounded,
                          color: ColorsManager.lightGrayColor,
                          size: 22.sp,
                        ),
                        validator: AppValidator.login,
                      ),
                      SizedBox(height: 16.h),

                      // Password field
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
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                        ),
                        validator: AppValidator.password,
                      ),
                      SizedBox(height: 8.h),

                      // Forgot password
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: TextButton(
                          onPressed: () {
                            // TODO: navigate to forgot password screen
                          },
                          child: Text(
                            'نسيت كلمة المرور؟',
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontWeight: FontWeightHelper.semiBold,
                              color: ColorsManager.mainColor,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 16.h),

                      // Login button
                      state is AuthLoading
                          ? const Center(
                              child: CircularProgressIndicator(
                                color: ColorsManager.mainColor,
                              ),
                            )
                          : ButtonCustum(
                              textButton: 'تسجيل الدخول',
                              onPressed: () {
                                if (_formKey.currentState?.validate() ?? false) {
                                  context.read<AuthCubit>().login(
                                        identifier: _identifierController.text.trim(),
                                        password: _passwordController.text,
                                      );
                                }
                              },
                            ),
                      SizedBox(height: 24.h),

                      // Register link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'ليس لديك حساب تجاري؟',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorsManager.lightGrayColor,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pushNamed(
                                context,
                                NamedRoutesApp.registerScreen,
                              );
                            },
                            child: Text(
                              'سجل متجرك الآن',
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
