import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_vendor_app/core/di/dependency_injection.dart';
import 'package:souqplus_vendor_app/core/routing/routes_app.dart';
import 'package:souqplus_vendor_app/core/themes/color_manager.dart';
import 'package:souqplus_vendor_app/core/themes/font_weight_helper.dart';
import 'package:souqplus_vendor_app/core/themes/styles_manager.dart';
import 'package:souqplus_vendor_app/core/widgets/confirm_dialog.dart';
import 'package:souqplus_vendor_app/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:souqplus_vendor_app/features/authentication/presentation/cubit/auth_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'حسابي',
            style: StylesManager.font18SemiBold.copyWith(
              color: ColorManager.darkBlue,
              fontWeight: FontWeightHelper.bold,
            ),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
        ),
        body: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is AuthLoggedOut) {
              Navigator.pushNamedAndRemoveUntil(
                context,
                NamedRoutesApp.loginScreen,
                (route) => false,
              );
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: Column(
                children: [
                  // User Profile Header Card
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 64.w,
                          height: 64.w,
                          decoration: BoxDecoration(
                            color: ColorManager.primary.withOpacity(0.12),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.person_rounded,
                            size: 36.sp,
                            color: ColorManager.primary,
                          ),
                        ),
                        SizedBox(width: 14.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'مصعب محمد',
                                style: StylesManager.font16SemiBold.copyWith(
                                  color: ColorManager.darkBlue,
                                  fontWeight: FontWeightHelper.bold,
                                ),
                              ),
                              SizedBox(height: 2.h),
                              Text(
                                'مالك متجر التميز',
                                style: StylesManager.font12Medium.copyWith(
                                  color: ColorManager.primary,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                'vendor@souqplus.com',
                                style: StylesManager.font12Regular.copyWith(
                                  color: ColorManager.gray,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24.h),

                  // Menu Sections
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        _buildMenuItem(
                          icon: Icons.storefront_rounded,
                          title: 'إدارة بيانات المتجر',
                          subtitle: 'اسم المتجر، الشعار، العنوان ورسوم التوصيل',
                          onTap: () {
                            Navigator.pushNamed(context, NamedRoutesApp.storeManagementScreen);
                          },
                        ),
                        const Divider(height: 1),
                        _buildMenuItem(
                          icon: Icons.notifications_active_rounded,
                          title: 'الإشعارات والتنبيهات',
                          subtitle: 'عرض وتخصيص إشعارات الطلبات والمخزون',
                          onTap: () {
                            Navigator.pushNamed(context, NamedRoutesApp.notificationsScreen);
                          },
                        ),
                        const Divider(height: 1),
                        _buildMenuItem(
                          icon: Icons.support_agent_rounded,
                          title: 'المساعدة والدعم الفني',
                          subtitle: 'تواصل مع فريق الدعم لحل أي مشكلة',
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: const Text('فريق الدعم الفني متواجد على مدار الساعة: support@souqplus.com'),
                                backgroundColor: ColorManager.primary,
                              ),
                            );
                          },
                        ),
                        const Divider(height: 1),
                        _buildMenuItem(
                          icon: Icons.policy_rounded,
                          title: 'الشروط والأحكام السياسية',
                          subtitle: 'سياسة الخصوصية واستخدام التطبيق',
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24.h),

                  // Logout Button Card
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: ListTile(
                      onTap: () async {
                        final confirm = await ConfirmDialog.show(
                          context,
                          title: 'تسجيل الخروج',
                          content: 'هل أنت متأكد من تسجيل الخروج من التطبيق؟',
                          confirmText: 'تسجيل الخروج',
                          confirmColor: ColorManager.coralRed,
                          icon: Icons.logout_rounded,
                        );
                        if (confirm == true) {
                          context.read<AuthCubit>().logout();
                        }
                      },
                      leading: Container(
                        padding: EdgeInsets.all(8.w),
                        decoration: BoxDecoration(
                          color: ColorManager.coralRed.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.logout_rounded,
                          color: ColorManager.coralRed,
                          size: 20.sp,
                        ),
                      ),
                      title: Text(
                        'تسجيل الخروج',
                        style: StylesManager.font14Medium.copyWith(
                          color: ColorManager.coralRed,
                          fontWeight: FontWeightHelper.bold,
                        ),
                      ),
                      trailing: Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 14.sp,
                        color: ColorManager.coralRed,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      leading: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: ColorManager.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Icon(icon, color: ColorManager.primary, size: 22.sp),
      ),
      title: Text(
        title,
        style: StylesManager.font14Medium.copyWith(
          color: ColorManager.darkBlue,
          fontWeight: FontWeightHelper.bold,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: StylesManager.font12Regular.copyWith(
          color: ColorManager.gray,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios_rounded,
        size: 14.sp,
        color: ColorManager.gray,
      ),
    );
  }
}
