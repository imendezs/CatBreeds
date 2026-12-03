import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/app_error.dart';
import '../../../../core/network/dio_client.dart';
import '../models/breed_model.dart';

class BreedsRemoteDatasource {
  BreedsRemoteDatasource(this._dio);

  final Dio _dio;

  Future<List<BreedModel>> getBreeds() async {
    try {
      final response = await _dio.get('/breeds');
      final data = response.data as List<dynamic>;
      return data
          .map((e) => BreedModel.fromJson(e as Map<String, dynamic>))
          .toList();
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
