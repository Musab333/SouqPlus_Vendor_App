import 'package:flutter/material.dart';
import 'package:souqplus_vendor_app/core/themes/color_manager.dart';

/// Centered loading indicator — use instead of raw CircularProgressIndicator.
class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(color: ColorsManager.mainColor),
    );
  }
}
