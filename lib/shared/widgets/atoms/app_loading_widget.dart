import 'package:flutter/material.dart';
import '../../../core/theme/theme.dart';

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
