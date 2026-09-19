import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_vendor_app/core/di/dependency_injection.dart';
import 'package:souqplus_vendor_app/core/routing/routes_app.dart';
import 'package:souqplus_vendor_app/core/themes/color_manager.dart';
import 'package:souqplus_vendor_app/core/themes/font_weight_helper.dart';
import 'package:souqplus_vendor_app/core/themes/styles_manager.dart';
import 'package:souqplus_vendor_app/core/widgets/confirm_dialog.dart';
import 'package:souqplus_vendor_app/core/widgets/empty_state_widget.dart';
import 'package:souqplus_vendor_app/core/widgets/error_state_widget.dart';
import 'package:souqplus_vendor_app/core/widgets/loading_widget.dart';
import 'package:souqplus_vendor_app/features/products/presentation/cubit/product_cubit.dart';
import 'package:souqplus_vendor_app/features/products/presentation/widgets/product_card_widget.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ProductCubit>()..fetchProducts(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'منتجاتي',
            style: StylesManager.font18SemiBold.copyWith(
              color: ColorManager.darkBlue,
              fontWeight: FontWeightHelper.bold,
            ),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
        ),
        floatingActionButton: Builder(
          builder: (cubitContext) => FloatingActionButton.extended(
            onPressed: () async {
              final result = await Navigator.pushNamed(
                context,
                NamedRoutesApp.addProductScreen,
              );
              if (result == true) {
                cubitContext.read<ProductCubit>().fetchProducts();
              }
            },
            backgroundColor: ColorManager.primary,
            icon: const Icon(Icons.add_rounded, color: Colors.white),
            label: Text(
              'إضافة منتج',
              style: StylesManager.font14Medium.copyWith(
                color: Colors.white,
                fontWeight: FontWeightHelper.semiBold,
              ),
            ),
          ),
        ),
        body: BlocConsumer<ProductCubit, ProductState>(
          listener: (context, state) {
            if (state is ProductActionSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: ColorManager.primary,
                ),
              );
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
            return Column(
              children: [
                // Search Bar Container
                Container(
                  color: Colors.white,
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 8.h,
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (val) =>
                        context.read<ProductCubit>().filterProducts(val),
                    decoration: InputDecoration(
                      hintText: 'ابحث بالاسم أو التصنيف...',
                      hintStyle: StylesManager.font14Regular.copyWith(
                        color: ColorManager.gray,
                      ),
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: ColorsManager.lightGrayColor,
                      ),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(
                                Icons.clear_rounded,
                                color: ColorsManager.lightGrayColor,
                              ),
                              onPressed: () {
                                _searchController.clear();
                                context.read<ProductCubit>().filterProducts('');
                              },
                            )
                          : null,
                      filled: true,
                      fillColor: Colors.grey.withOpacity(0.08),
                      contentPadding: EdgeInsets.symmetric(vertical: 10.h),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.r),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                // List View Body
                Expanded(child: _buildBody(context, state)),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, ProductState state) {
    if (state is ProductLoading) {
      return const LoadingWidget();
    } else if (state is ProductError && state is! ProductActionSuccess) {
      return ErrorStateWidget(
        message: state.message,
        onRetry: () => context.read<ProductCubit>().fetchProducts(),
      );
    } else if (state is ProductLoaded) {
      if (state.products.isEmpty) {
        return EmptyStateWidget(
          title: 'لا توجد منتجات',
          subtitle: 'ابدأ بإضافة منتجك الأول لمتجرك الآن.',
          icon: Icons.inventory_2_outlined,
          // buttonText: 'إضافة منتج جديد',
          // onActionPressed: () async {
          //   final result = await Navigator.pushNamed(
          //     context,
          //     NamedRoutesApp.addProductScreen,
          //   );
          //   if (result == true) {
          //     context.read<ProductCubit>().fetchProducts();
          //   }
          // },
        );
      }

      return RefreshIndicator(
        onRefresh: () => context.read<ProductCubit>().fetchProducts(),
        color: ColorManager.primary,
        child: ListView.builder(
          padding: EdgeInsets.all(16.w),
          itemCount: state.products.length,
          itemBuilder: (context, index) {
            final product = state.products[index];
            return ProductCardWidget(
              product: product,
              onTap: () {
                Navigator.pushNamed(
                  context,
                  NamedRoutesApp.productDetailsScreen,
                  arguments: {'product': product},
                );
              },
              onEdit: () async {
                final result = await Navigator.pushNamed(
                  context,
                  NamedRoutesApp.editProductScreen,
                  arguments: {'product': product},
                );
                if (result == true) {
                  context.read<ProductCubit>().fetchProducts();
                }
              },
              onDelete: () async {
                final confirm = await ConfirmDialog.show(
                  context,
                  title: 'حذف المنتج',
                  content:
                      'هل أنت متأكد من حذف هذا المنتج؟ لا يمكن التراجع عن هذه الخطوة.',
                  confirmText: 'حذف',
                  confirmColor: ColorManager.coralRed,
                  icon: Icons.delete_outline_rounded,
                );
                if (confirm == true) {
                  context.read<ProductCubit>().deleteProduct(product.id);
                }
              },
            );
          },
        ),
      );
    }
    return const SizedBox.shrink();
  }
}
