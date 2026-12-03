import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_breakpoints.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/atoms/app_loading_widget.dart';
import '../../../../shared/widgets/atoms/app_network_image.dart';
import '../../../../shared/widgets/molecules/app_error_widget.dart';
import '../../../breeds/data/models/breed_model.dart';
import '../viewmodels/breed_detail_viewmodel.dart';
import '../widgets/breed_info_panel.dart';

class BreedDetailPage extends ConsumerWidget {
  final String breedId;

  const BreedDetailPage({super.key, required this.breedId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final breedAsync = ref.watch(breedDetailProvider(breedId));

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: breedAsync.when(
              loading: () => const AppLoadingWidget(),
              error: (e, _) => AppErrorWidget(
                message: e.toString(),
                isRetrying:
                    breedAsync.isRefreshing || breedAsync.isReloading,
                onRetry: () =>
                    ref.invalidate(breedDetailProvider(breedId)),
              ),
              data: (breed) => SafeArea(
                top: false,
                child: _DetailBody(breed: breed),
              ),
            ),
          ),
          const Positioned(
            top: 0,
            left: 0,
            child: _BackButton(),
          ),
        ],
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  const _BackButton();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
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
            onPressed: () =>
                context.canPop() ? context.pop() : context.go(AppRoutes.breeds),
          ),
        ),
      ),
    );
  }
}

class _DetailBody extends StatelessWidget {
  final BreedModel breed;

  const _DetailBody({required this.breed});

  @override
  Widget build(BuildContext context) {
    final isTwoPane =
        MediaQuery.sizeOf(context).width >= AppBreakpoints.medium;

    if (isTwoPane) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 4,
            child: AppNetworkImage(imageUrl: breed.imageUrl),
          ),
          Expanded(
            flex: 5,
            child: SingleChildScrollView(
              child: BreedInfoPanel(breed: breed),
            ),
          ),
        ],
      );
    }
    return Column(
      children: [
        AppNetworkImage(
          imageUrl: breed.imageUrl,
          height: AppSizes.detailImageHeight,
        ),
        Expanded(
          child: SingleChildScrollView(
            child: BreedInfoPanel(breed: breed),
          ),
        ),
      ],
    );
  }
}
