import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:catbreeds/features/breeds/data/repositories/breeds_repository.dart';
import 'package:catbreeds/features/breeds/presentation/viewmodels/breeds_viewmodel.dart';
import '../../../../fixtures/breed_fixtures.dart';
import '../../../../fixtures/fake_breeds_repository.dart';

void main() {
  late ProviderContainer container;

  setUp(() {
    container = ProviderContainer(
      overrides: [
        breedsRepositoryProvider.overrideWithValue(const FakeBreedsRepository()),
      ],
    );
  });

  tearDown(() => container.dispose());

  group('BreedsViewModel', () {
    test('loads breeds on build', () async {
      final result = await container.read(breedsViewModelProvider.future);

      expect(result, fakeBreeds);
      expect(result, hasLength(2));
    });
  });

  group('SearchQueryNotifier', () {
    test('starts with empty query', () {
      expect(container.read(searchQueryProvider), '');
    });

    test('updates query after debounce', () async {
      container.read(searchQueryProvider.notifier).updateSearchQuery('abys');
      expect(container.read(searchQueryProvider), '');

      await Future.delayed(const Duration(milliseconds: 1200));
      expect(container.read(searchQueryProvider), 'abys');
    });

    test('debounces rapid updates', () async {
      container.read(searchQueryProvider.notifier)
        ..updateSearchQuery('a')
        ..updateSearchQuery('ab');

      await Future.delayed(const Duration(milliseconds: 1200));
      expect(container.read(searchQueryProvider), 'ab');
    });

    test('applies empty query immediately', () async {
      container.read(searchQueryProvider.notifier).updateSearchQuery('a');
      container.read(searchQueryProvider.notifier).updateSearchQuery('');
      expect(container.read(searchQueryProvider), '');

      await Future.delayed(const Duration(milliseconds: 1200));
      expect(container.read(searchQueryProvider), '');
    });
  });

  group('filteredBreedsProvider', () {
    test('returns all breeds when query is empty', () async {
      await container.read(breedsViewModelProvider.future);

      final result = container.read(filteredBreedsProvider);
      final breeds = result.value!;

      expect(breeds, hasLength(2));
    });

    test('filters breeds by name', () async {
      await container.read(breedsViewModelProvider.future);

      container.read(searchQueryProvider.notifier).updateSearchQuery('aby');
      await Future.delayed(const Duration(milliseconds: 1200));

      final breeds = container.read(filteredBreedsProvider).value!;
      expect(breeds, hasLength(1));
      expect(breeds.first.name, 'Abyssinian');
    });

    test('returns empty when no breed matches', () async {
      await container.read(breedsViewModelProvider.future);

      container.read(searchQueryProvider.notifier).updateSearchQuery('xyz');
      await Future.delayed(const Duration(milliseconds: 1200));

      final breeds = container.read(filteredBreedsProvider).value!;
      expect(breeds, isEmpty);
    });

    test('is case-insensitive', () async {
      await container.read(breedsViewModelProvider.future);

      container.read(searchQueryProvider.notifier).updateSearchQuery('AEGE');
      await Future.delayed(const Duration(milliseconds: 1200));

      final breeds = container.read(filteredBreedsProvider).value!;
      expect(breeds, hasLength(1));
      expect(breeds.first.name, 'Aegean');
    });
  });
}
