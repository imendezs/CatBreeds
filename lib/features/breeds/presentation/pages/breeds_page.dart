import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/atoms/app_loading_widget.dart';
import '../../../../shared/widgets/molecules/app_empty_widget.dart';
import '../../../../shared/widgets/molecules/app_error_widget.dart';
import '../../../../shared/widgets/molecules/app_search_bar.dart';
import '../../data/models/breed_model.dart';
import '../viewmodels/breeds_viewmodel.dart';
import '../widgets/breed_card.dart';

class BreedsPage extends ConsumerWidget {
  const BreedsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final breedsAsync = ref.watch(filteredBreedsProvider);
    final query = ref.watch(searchQueryProvider).trim();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cat Breeds'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(
            AppSizes.buttonHeight + AppSpacing.md,
          ),
          child: Padding(
            padding: const EdgeInsets.only(
              left: AppSpacing.md,
              right: AppSpacing.md,
              bottom: AppSpacing.md,
            ),
            child: AppSearchBar(
              hintText: 'Search breed...',
              onChanged: (query) =>
                  ref.read(searchQueryProvider.notifier).update(query),
            ),
          ),
        ),
      ),
      body: SafeArea(
        top: false,
        child: breedsAsync.when(
        loading: () => const AppLoadingWidget(),
        error: (e, _) => AppErrorWidget(
          message: e.toString(),
          isRetrying: breedsAsync.isRefreshing || breedsAsync.isReloading,
          onRetry: () => ref.invalidate(breedsViewModelProvider),
        ),
        data: (breeds) =>
            breeds.isEmpty ? _emptyState(query) : _breedsGrid(breeds),
        ),
      ),
    );
  }

  Widget _emptyState(String query) {
    if (query.isNotEmpty) {
      return AppEmptyWidget(
        message: 'No results for "$query"',
        subtitle: 'Try a different breed name',
      );
    }
    return const AppEmptyWidget(
      message: 'No breeds available',
      icon: Icons.info_outline,
    );
  }

  Widget _breedsGrid(List<BreedModel> breeds) {
    return GridView.builder(
      padding: const EdgeInsets.all(AppSpacing.md),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: AppSizes.breedCardMaxWidth,
        mainAxisExtent: AppSizes.breedCardHeight,
        mainAxisSpacing: AppSpacing.sm,
        crossAxisSpacing: AppSpacing.sm,
      ),
      itemCount: breeds.length,
      itemBuilder: (context, index) {
        final breed = breeds[index];
        return BreedCard(
          key: ValueKey(breed.id),
          breed: breed,
          onTap: () => context.push(
            AppRoutes.breedDetailPath(breed.id),
            extra: breed,
          ),
        );
      },
    );
  }
}
