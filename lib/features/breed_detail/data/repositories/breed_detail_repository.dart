import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/models/breed_model.dart';
import '../datasources/breed_detail_remote_datasource.dart';

class BreedDetailRepository {
  BreedDetailRepository(this._datasource);

  final BreedDetailRemoteDatasource _datasource;

  Future<BreedModel> getBreedById(String id) =>
      _datasource.getBreedById(id);
}

final breedDetailRepositoryProvider = Provider<BreedDetailRepository>((ref) {
  return BreedDetailRepository(ref.watch(breedDetailRemoteDatasourceProvider));
});
