import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../breeds/data/models/breed_model.dart';
import '../../../breeds/data/repositories/breeds_repository.dart';

final breedDetailProvider =
    FutureProvider.autoDispose.family<BreedModel, String>((ref, id) {
  return ref.watch(breedsRepositoryProvider).getBreedById(id);
});
