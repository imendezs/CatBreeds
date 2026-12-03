import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:catbreeds/features/breeds/data/datasources/breeds_remote_datasource.dart';
import 'package:catbreeds/features/breeds/data/repositories/breeds_repository.dart';
import '../../../../fixtures/breed_fixtures.dart';

class MockDatasource extends Mock implements BreedsRemoteDatasource {}

void main() {
  late MockDatasource mockDatasource;
  late BreedsRepository repository;

  setUp(() {
    mockDatasource = MockDatasource();
    repository = BreedsRepository(mockDatasource);
  });

  test('delegates to datasource and returns its result', () async {
    when(() => mockDatasource.getBreeds())
        .thenAnswer((_) async => fakeBreeds);

    final result = await repository.getBreeds();

    expect(result, fakeBreeds);
    verify(() => mockDatasource.getBreeds()).called(1);
    verifyNoMoreInteractions(mockDatasource);
  });

  test('propagates error from datasource', () async {
    when(() => mockDatasource.getBreeds())
        .thenThrow(Exception('network error'));

    expect(() => repository.getBreeds(), throwsException);
  });

  test('getBreedById delegates to datasource', () async {
    when(() => mockDatasource.getBreedById('abys'))
        .thenAnswer((_) async => fakeBreed);

    final result = await repository.getBreedById('abys');

    expect(result, fakeBreed);
    verify(() => mockDatasource.getBreedById('abys')).called(1);
  });
}
