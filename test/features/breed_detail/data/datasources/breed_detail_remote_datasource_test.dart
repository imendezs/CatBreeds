import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:catbreeds/core/network/app_error.dart';
import 'package:catbreeds/features/breed_detail/data/datasources/breed_detail_remote_datasource.dart';
import '../../../../fixtures/breed_fixtures.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late MockDio mockDio;
  late BreedDetailRemoteDatasource datasource;

  setUp(() {
    mockDio = MockDio();
    datasource = BreedDetailRemoteDatasource(mockDio);
  });

  test('returns BreedModel on 200', () async {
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

  test('throws AppError on DioException', () {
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

  test('throws AppError when response is not a breed map', () {
    when(() => mockDio.get('/breeds/abys')).thenAnswer(
      (_) async => Response(
        requestOptions: RequestOptions(path: '/breeds/abys'),
        data: <dynamic>[],
        statusCode: 200,
      ),
    );

    expect(
      () => datasource.getBreedById('abys'),
      throwsA(
        isA<AppError>().having(
          (e) => e.message,
          'message',
          'Something went wrong. Please try again.',
        ),
      ),
    );
  });
}
