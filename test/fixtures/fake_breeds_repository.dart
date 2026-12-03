import 'package:catbreeds/shared/models/breed_model.dart';
import 'package:catbreeds/features/breeds/data/repositories/breeds_repository.dart';
import 'breed_fixtures.dart';

class FakeBreedsRepository implements BreedsRepository {
  final List<BreedModel> _breeds;
  final Object? _error;

  const FakeBreedsRepository([this._breeds = fakeBreeds, this._error]);

  @override
  Future<List<BreedModel>> getBreeds() async =>
      _error != null ? throw _error : _breeds;
}
