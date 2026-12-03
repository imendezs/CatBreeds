import 'package:dio/dio.dart';

class AppError implements Exception {
  final String message;

  const AppError(this.message);

  factory AppError.fromDio(DioException e) {
    return switch (e.type) {
      DioExceptionType.connectionError =>
        const AppError('No internet connection. Please check your network.'),
      DioExceptionType.connectionTimeout =>
        const AppError('Could not connect. Please try again.'),
      DioExceptionType.sendTimeout =>
        const AppError('Could not send the request. Please try again.'),
      DioExceptionType.receiveTimeout =>
        const AppError('The server is taking too long. Please try again.'),
      DioExceptionType.badResponse =>
        AppError(_statusMessage(e.response?.statusCode)),
      DioExceptionType.cancel => const AppError('Request was cancelled.'),
      DioExceptionType.badCertificate =>
        const AppError('Secure connection failed.'),
      _ => const AppError('Something went wrong. Please try again.'),
    };
  }

  static String _statusMessage(int? code) => switch (code) {
    400 => 'The request could not be completed.',
    401 || 403 => 'Access denied.',
    404 => 'This content is not available right now.',
    429 => 'Too many attempts. Please try again in a moment.',
    int c when c >= 500 => 'The server is having issues. Please try again later.',
    _ => 'Something went wrong. Please try again.',
  };

  @override
  String toString() => message;
}
