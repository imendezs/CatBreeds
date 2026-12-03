import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/app_error.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../shared/models/breed_model.dart';

class BreedsRemoteDatasource {
  BreedsRemoteDatasource(this._dio);

  final Dio _dio;

  Future<List<BreedModel>> getBreeds() => _request(() async {
        final response = await _dio.get('/breeds');
        final data = response.data as List<dynamic>;
        return data
            .map(BreedModel.tryFromJson)
            .whereType<BreedModel>()
            .toList();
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
