import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';

class AppLoadingWidget extends StatelessWidget {
  const AppLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: AppSizes.loaderSize,
        height: AppSizes.loaderSize,
        child: CircularProgressIndicator(
          strokeWidth: AppSizes.loaderStrokeWidth,
          color: AppColors.primary,
        ),
      ),
    );
  }
}
