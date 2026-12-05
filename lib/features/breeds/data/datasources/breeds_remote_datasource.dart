import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/dio_request.dart';
import '../../../../shared/models/breed_model.dart';

class BreedsRemoteDatasource {
  BreedsRemoteDatasource(this._dio);

  final Dio _dio;

  Future<List<BreedModel>> getBreeds() => dioRequest(() async {
        final response = await _dio.get('/breeds');
        final data = response.data as List<dynamic>;
        return data
            .map(BreedModel.tryFromJson)
            .whereType<BreedModel>()
            .toList();
      });
}

final breedsRemoteDatasourceProvider = Provider<BreedsRemoteDatasource>((ref) {
  return BreedsRemoteDatasource(ref.watch(dioProvider));
});
