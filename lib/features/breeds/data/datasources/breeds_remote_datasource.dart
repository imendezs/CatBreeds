import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/app_error.dart';
import '../../../../core/network/dio_client.dart';
import '../models/breed_model.dart';

class BreedsRemoteDatasource {
  BreedsRemoteDatasource(this._dio);

  final Dio _dio;

  Future<List<BreedModel>> getBreeds() => _request(() async {
        final response = await _dio.get('/breeds');
        final data = response.data as List<dynamic>;
        return data
            .map((e) => BreedModel.fromJson(e as Map<String, dynamic>))
            .toList();
      });

  Future<BreedModel> getBreedById(String id) => _request(() async {
        final response = await _dio.get('/breeds/$id');
        return BreedModel.fromJson(response.data as Map<String, dynamic>);
      });

  Future<T> _request<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on DioException catch (e) {
      throw AppError.fromDio(e);
    } catch (_) {
      throw const AppError('Something went wrong. Please try again.');
    }
  }
}

final breedsRemoteDatasourceProvider = Provider<BreedsRemoteDatasource>((ref) {
  return BreedsRemoteDatasource(ref.watch(dioProvider));
});
