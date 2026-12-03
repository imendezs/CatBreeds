import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_breakpoints.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/atoms/app_network_image.dart';
import '../../../breeds/data/models/breed_model.dart';
import '../widgets/breed_info_panel.dart';

class BreedDetailPage extends StatelessWidget {
  final BreedModel breed;

  const BreedDetailPage({super.key, required this.breed});

  @override
  Widget build(BuildContext context) {
    final isTwoPane =
        MediaQuery.sizeOf(context).width >= AppBreakpoints.medium;

    return Scaffold(
      body: SafeArea(
        top: false,
        child: isTwoPane
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    flex: 4,
                    child: _BreedHeroImage(imageUrl: breed.imageUrl),
                  ),
                  Expanded(
                    flex: 5,
                    child: SingleChildScrollView(
                      child: BreedInfoPanel(breed: breed),
                    ),
                  ),
                ],
              )
            : Column(
                children: [
                  _BreedHeroImage(
                    imageUrl: breed.imageUrl,
                    height: AppSizes.detailImageHeight,
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: BreedInfoPanel(breed: breed),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _BreedHeroImage extends StatelessWidget {
  final String? imageUrl;
  final double? height;

  const _BreedHeroImage({this.imageUrl, this.height});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AppNetworkImage(
          imageUrl: imageUrl,
          height: height,
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.overlayDark,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new, size: AppSizes.iconSm),
                color: AppColors.white,
                onPressed: () => context.pop(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
