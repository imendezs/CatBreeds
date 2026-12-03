import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../datasources/breeds_remote_datasource.dart';
import '../../../../shared/models/breed_model.dart';

class BreedsRepository {
  BreedsRepository(this._datasource);

  final BreedsRemoteDatasource _datasource;

  Future<List<BreedModel>> getBreeds() => _datasource.getBreeds();
}

final breedsRepositoryProvider = Provider<BreedsRepository>((ref) {
  return BreedsRepository(ref.watch(breedsRemoteDatasourceProvider));
});
