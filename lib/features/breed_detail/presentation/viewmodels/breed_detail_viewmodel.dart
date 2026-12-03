import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/models/breed_model.dart';
import '../../data/repositories/breed_detail_repository.dart';

final breedDetailProvider =
    FutureProvider.autoDispose.family<BreedModel, String>((ref, id) {
  return ref.watch(breedDetailRepositoryProvider).getBreedById(id);
});
