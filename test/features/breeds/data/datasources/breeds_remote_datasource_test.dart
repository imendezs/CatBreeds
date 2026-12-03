import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:catbreeds/core/network/app_error.dart';
import 'package:catbreeds/features/breeds/data/datasources/breeds_remote_datasource.dart';
import '../../../../fixtures/breed_fixtures.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late MockDio mockDio;
  late BreedsRemoteDatasource datasource;

  setUp(() {
    mockDio = MockDio();
    datasource = BreedsRemoteDatasource(mockDio);
  });

  group('success', () {
    test('returns List<BreedModel> on 200', () async {
      when(() => mockDio.get('/breeds')).thenAnswer(
        (_) async => Response(
          requestOptions: RequestOptions(path: '/breeds'),
          data: [breedJson, breedJsonNoOptionals],
          statusCode: 200,
        ),
      );

      final result = await datasource.getBreeds();

      expect(result, hasLength(2));
      expect(result[0].id, 'abys');
      expect(result[1].id, 'aege');
      verify(() => mockDio.get('/breeds')).called(1);
    });

    test('returns empty list when response is empty', () async {
      when(() => mockDio.get('/breeds')).thenAnswer(
        (_) async => Response(
          requestOptions: RequestOptions(path: '/breeds'),
          data: <dynamic>[],
          statusCode: 200,
        ),
      );

      final result = await datasource.getBreeds();

      expect(result, isEmpty);
    });

    test('getBreedById returns BreedModel on 200', () async {
      when(() => mockDio.get('/breeds/abys')).thenAnswer(
        (_) async => Response(
          requestOptions: RequestOptions(path: '/breeds/abys'),
          data: breedJson,
          statusCode: 200,
        ),
      );

      final result = await datasource.getBreedById('abys');

      expect(result.id, 'abys');
      expect(result.name, 'Abyssinian');
      verify(() => mockDio.get('/breeds/abys')).called(1);
    });

    test('throws AppError when response is not a list', () {
      when(() => mockDio.get('/breeds')).thenAnswer(
        (_) async => Response(
          requestOptions: RequestOptions(path: '/breeds'),
          data: {'unexpected': 'shape'},
          statusCode: 200,
        ),
      );

      expect(
        () => datasource.getBreeds(),
        throwsA(
          isA<AppError>().having(
            (e) => e.message,
            'message',
            'Something went wrong. Please try again.',
          ),
        ),
      );
    });

    test('getBreedById throws AppError on DioException', () {
      when(() => mockDio.get('/breeds/abys')).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/breeds/abys'),
          type: DioExceptionType.connectionError,
        ),
      );

      expect(
        () => datasource.getBreedById('abys'),
        throwsA(isA<AppError>()),
      );
    });
  });

  group('errors', () {
    final errorCases = {
      DioExceptionType.badResponse: 'Something went wrong. Please try again.',
      DioExceptionType.connectionTimeout: 'Could not connect. Please try again.',
      DioExceptionType.receiveTimeout: 'The server is taking too long. Please try again.',
      DioExceptionType.sendTimeout: 'Could not send the request. Please try again.',
      DioExceptionType.connectionError: 'No internet connection. Please check your network.',
      DioExceptionType.cancel: 'Request was cancelled.',
      DioExceptionType.unknown: 'Something went wrong. Please try again.',
    };

    for (final entry in errorCases.entries) {
      test('throws AppError with message for ${entry.key.name}', () {
        when(() => mockDio.get('/breeds')).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: '/breeds'),
            type: entry.key,
          ),
        );

        expect(
          () => datasource.getBreeds(),
          throwsA(
            isA<AppError>().having(
              (e) => e.message,
              'message',
              entry.value,
            ),
          ),
        );
      });
    }
  });
}
