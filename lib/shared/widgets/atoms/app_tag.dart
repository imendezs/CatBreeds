import 'package:flutter/material.dart';
import '../../../core/theme/theme.dart';

class AppTag extends StatelessWidget {
  final String label;
  final bool accent;

  const AppTag({super.key, required this.label, this.accent = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: accent
            ? AppColors.primary.withValues(alpha: 0.12)
            : AppColors.background,
        borderRadius:
            accent ? AppBorderRadius.pillRadius : AppBorderRadius.cardRadius,
        border: Border.all(
          color: accent
              ? AppColors.primary.withValues(alpha: 0.3)
              : AppColors.border,
        ),
      ),
      child: Text(
        label,
        style: accent
            ? AppTextStyles.detailSectionLabel
            : Theme.of(context).textTheme.labelMedium,
      ),
    );
  }
}
