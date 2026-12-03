import 'package:catbreeds/shared/models/breed_model.dart';
import 'package:catbreeds/features/breed_detail/data/repositories/breed_detail_repository.dart';
import 'breed_fixtures.dart';

class FakeBreedDetailRepository implements BreedDetailRepository {
  final List<BreedModel> _breeds;
  final Object? _error;

  const FakeBreedDetailRepository([this._breeds = fakeBreeds, this._error]);

  @override
  Future<BreedModel> getBreedById(String id) async => _error != null
      ? throw _error
      : _breeds.firstWhere((b) => b.id == id, orElse: () => _breeds.first);
}
