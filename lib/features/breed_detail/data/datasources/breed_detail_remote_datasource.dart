import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/app_error.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../shared/models/breed_model.dart';

class BreedDetailRemoteDatasource {
  BreedDetailRemoteDatasource(this._dio);

  final Dio _dio;

  Future<BreedModel> getBreedById(String id) async {
    try {
      final response = await _dio.get('/breeds/$id');
      return BreedModel.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw AppError.fromDio(e);
    } catch (_) {
      throw const AppError('Something went wrong. Please try again.');
    }
  }
}

final breedDetailDatasourceProvider =
    Provider<BreedDetailRemoteDatasource>((ref) {
  return BreedDetailRemoteDatasource(ref.watch(dioProvider));
});
