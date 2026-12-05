import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/dio_request.dart';
import '../../../../shared/models/breed_model.dart';

class BreedDetailRemoteDatasource {
  BreedDetailRemoteDatasource(this._dio);

  final Dio _dio;

  Future<BreedModel> getBreedById(String id) => dioRequest(() async {
        final response = await _dio.get('/breeds/$id');
        return BreedModel.fromJson(response.data as Map<String, dynamic>);
      });
}

final breedDetailRemoteDatasourceProvider =
    Provider<BreedDetailRemoteDatasource>((ref) {
  return BreedDetailRemoteDatasource(ref.watch(dioProvider));
});
