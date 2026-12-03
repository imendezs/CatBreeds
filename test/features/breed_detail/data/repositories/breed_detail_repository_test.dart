import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:catbreeds/features/breed_detail/data/datasources/breed_detail_remote_datasource.dart';
import 'package:catbreeds/features/breed_detail/data/repositories/breed_detail_repository.dart';
import '../../../../fixtures/breed_fixtures.dart';

class MockDatasource extends Mock implements BreedDetailRemoteDatasource {}

void main() {
  late MockDatasource mockDatasource;
  late BreedDetailRepository repository;

  setUp(() {
    mockDatasource = MockDatasource();
    repository = BreedDetailRepository(mockDatasource);
  });

  test('getBreedById delegates to datasource', () async {
    when(() => mockDatasource.getBreedById('abys'))
        .thenAnswer((_) async => fakeBreed);

    final result = await repository.getBreedById('abys');

    expect(result, fakeBreed);
    verify(() => mockDatasource.getBreedById('abys')).called(1);
    verifyNoMoreInteractions(mockDatasource);
  });

  test('propagates error from datasource', () async {
    when(() => mockDatasource.getBreedById('abys'))
        .thenThrow(Exception('network error'));

    expect(() => repository.getBreedById('abys'), throwsException);
  });
}
