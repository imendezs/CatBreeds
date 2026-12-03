import 'package:catbreeds/features/breeds/data/models/breed_model.dart';
import 'package:catbreeds/features/breeds/data/repositories/breeds_repository.dart';
import 'breed_fixtures.dart';

class FakeBreedsRepository implements BreedsRepository {
  final List<BreedModel> _breeds;

  const FakeBreedsRepository([this._breeds = fakeBreeds]);

  @override
  Future<List<BreedModel>> getBreeds() async => _breeds;
}
