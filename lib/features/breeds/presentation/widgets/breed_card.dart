import 'package:flutter/material.dart';
import '../../../../core/theme/app_border_radius.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/atoms/app_network_image.dart';
import '../../data/models/breed_model.dart';

class BreedCard extends StatelessWidget {
  final BreedModel breed;
  final VoidCallback onTap;

  const BreedCard({super.key, required this.breed, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppBorderRadius.cardRadius,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              AppNetworkImage(
                imageUrl: breed.imageUrl,
                width: AppSizes.breedCardImageSize,
                height: AppSizes.breedCardImageSize,
                borderRadius: AppBorderRadius.cardRadius,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      breed.name,
                      style: AppTextStyles.breedName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (breed.origin.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.xs),
                      _MetaRow(
                        icon: Icons.location_on_outlined,
                        label: breed.origin,
                      ),
                    ],
                    if (breed.breedGroup != null) ...[
                      const SizedBox(height: AppSpacing.xs),
                      _MetaRow(
                        icon: Icons.category_outlined,
                        label: breed.breedGroup!,
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              const Icon(
                Icons.chevron_right,
                size: AppSizes.iconMd,
                color: AppColors.secondaryText,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  final IconData icon;
  final String label;

  const _MetaRow({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: AppSizes.iconXs, color: AppColors.secondaryText),
        const SizedBox(width: AppSpacing.xs),
        Expanded(
          child: Text(
            label,
            style: AppTextStyles.breedMeta,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
