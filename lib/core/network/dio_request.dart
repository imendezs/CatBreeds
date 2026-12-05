import 'package:dio/dio.dart';
import 'app_error.dart';

Future<T> dioRequest<T>(Future<T> Function() call) async {
  try {
    return await call();
  } on DioException catch (e) {
    throw AppError.fromDio(e);
  } catch (_) {
    throw const AppError('Something went wrong. Please try again.');
  }
}
