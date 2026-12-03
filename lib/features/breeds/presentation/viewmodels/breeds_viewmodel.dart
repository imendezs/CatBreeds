import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/models/breed_model.dart';
import '../../data/repositories/breeds_repository.dart';

class SearchQueryNotifier extends Notifier<String> {
  static const Duration _debounce = Duration(seconds: 1);
  Timer? _timer;

  @override
  String build() {
    ref.onDispose(() => _timer?.cancel());
    return '';
  }

  void updateSearchQuery(String query) {
    _timer?.cancel();
    if (query.isEmpty) {
      state = query;
      return;
    }
    _timer = Timer(_debounce, () => state = query);
  }
}

class BreedsViewModel extends AsyncNotifier<List<BreedModel>> {
  @override
  Future<List<BreedModel>> build() async {
    return ref.watch(breedsRepositoryProvider).getBreeds();
  }
}

final searchQueryProvider = NotifierProvider<SearchQueryNotifier, String>(
  SearchQueryNotifier.new,
);

final breedsViewModelProvider =
    AsyncNotifierProvider<BreedsViewModel, List<BreedModel>>(
  BreedsViewModel.new,
);

final filteredBreedsProvider = Provider<AsyncValue<List<BreedModel>>>((ref) {
  final breedsAsync = ref.watch(breedsViewModelProvider);
  final query = ref.watch(searchQueryProvider).toLowerCase().trim();

  return breedsAsync.whenData((breeds) {
    if (query.isEmpty) return breeds;
    return breeds
        .where((b) => b.name.toLowerCase().contains(query))
        .toList();
  });
});
