import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:catbreeds/core/router/app_router.dart';
import 'package:catbreeds/features/breed_detail/presentation/pages/breed_detail_page.dart';
import 'package:catbreeds/features/breed_detail/data/repositories/breed_detail_repository.dart';
import 'package:catbreeds/shared/models/breed_model.dart';
import 'package:catbreeds/features/breeds/data/repositories/breeds_repository.dart';
import 'package:catbreeds/features/breeds/presentation/pages/breeds_page.dart';
import 'package:catbreeds/features/breeds/presentation/viewmodels/breeds_viewmodel.dart';
import 'package:catbreeds/features/breeds/presentation/widgets/breed_card.dart';
import 'package:catbreeds/shared/widgets/atoms/app_loading_widget.dart';
import '../../../../fixtures/fake_breeds_repository.dart';
import '../../../../fixtures/fake_breed_detail_repository.dart';

Future<void> pumpPage(WidgetTester tester, BreedsRepository repo) {
  return tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null,
      overrides: [breedsRepositoryProvider.overrideWithValue(repo)],
      child: const MaterialApp(home: BreedsPage()),
    ),
  );
}

class _FlakyBreedsRepository extends FakeBreedsRepository {
  int calls = 0;

  @override
  Future<List<BreedModel>> getBreeds() {
    calls++;
    return calls == 1 ? Future.error('network down') : super.getBreeds();
  }
}

void main() {
  testWidgets('shows loading while fetching', (tester) async {
    await pumpPage(tester, const FakeBreedsRepository());
    expect(find.byType(AppLoadingWidget), findsOneWidget);
  });

  testWidgets('shows breed cards when data loads', (tester) async {
    await pumpPage(tester, const FakeBreedsRepository());
    await tester.pump();
    await tester.pump();

    expect(find.byType(BreedCard), findsNWidgets(2));
    expect(find.text('Abyssinian'), findsOneWidget);
    expect(find.text('Aegean'), findsOneWidget);
  });

  testWidgets('shows two columns on wide screens', (tester) async {
    tester.view.physicalSize = const Size(1000, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await pumpPage(tester, const FakeBreedsRepository());
    await tester.pump();
    await tester.pump();

    expect(find.byType(GridView), findsOneWidget);

    final firstCard = tester.getTopLeft(find.text('Abyssinian'));
    final secondCard = tester.getTopLeft(find.text('Aegean'));
    expect(firstCard.dx, isNot(secondCard.dx));
    expect(firstCard.dy, secondCard.dy);
  });

  testWidgets('shows empty message when no breeds', (tester) async {
    await pumpPage(tester, const FakeBreedsRepository([]));
    await tester.pump();
    await tester.pump();

    expect(find.text('No breeds available'), findsOneWidget);
  });

  testWidgets('shows no results message when search has no matches', (tester) async {
    await pumpPage(tester, const FakeBreedsRepository());
    await tester.pump();
    await tester.pump();

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));

    expect(find.text('No results for "zzz"'), findsOneWidget);
    expect(find.text('Try a different breed name'), findsOneWidget);
  });

  testWidgets('filters breeds by search query', (tester) async {
    await pumpPage(tester, const FakeBreedsRepository());
    await tester.pump();
    await tester.pump();

    await tester.enterText(find.byType(TextField), 'aby');
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));

    expect(find.text('Abyssinian'), findsOneWidget);
    expect(find.text('Aegean'), findsNothing);
  });

  testWidgets('clearing search restores the full list', (tester) async {
    await pumpPage(tester, const FakeBreedsRepository());
    await tester.pump();
    await tester.pump();

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    expect(find.byType(BreedCard), findsNothing);

    await tester.tap(find.byIcon(Icons.clear));
    await tester.pump();
    await tester.pump();

    expect(find.byType(BreedCard), findsNWidgets(2));
  });

  testWidgets('tapping a breed card opens its detail page', (tester) async {
    final router = GoRouter(
      initialLocation: AppRoutes.breeds,
      routes: [
        GoRoute(
          path: AppRoutes.breeds,
          builder: (_, _) => const BreedsPage(),
        ),
        GoRoute(
          path: AppRoutes.breedDetail,
          builder: (_, state) =>
              BreedDetailPage(breedId: state.pathParameters['id']!),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: [
          breedsRepositoryProvider
              .overrideWithValue(const FakeBreedsRepository()),
          breedDetailRepositoryProvider
              .overrideWithValue(const FakeBreedDetailRepository()),
        ],
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await tester.pump();
    await tester.pump();

    await tester.tap(find.text('Abyssinian'));
    await tester.pump();
    await tester.pump();

    expect(find.text('Temperament'), findsOneWidget);
    expect(find.text('Origin'), findsOneWidget);
  });

  testWidgets('shows error when fetch fails', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          filteredBreedsProvider.overrideWithValue(
            AsyncValue<List<BreedModel>>.error(
              'network error',
              StackTrace.empty,
            ),
          ),
        ],
        child: const MaterialApp(home: BreedsPage()),
      ),
    );
    await tester.pump();

    expect(find.byIcon(Icons.error_outline), findsOneWidget);
  });

  testWidgets('recovers breeds after retry', (tester) async {
    final repo = _FlakyBreedsRepository();
    await pumpPage(tester, repo);
    await tester.pump();
    await tester.pump();

    expect(find.text('network down'), findsOneWidget);
    expect(find.byType(BreedCard), findsNothing);

    await tester.tap(find.text('Retry'));
    await tester.pump();
    await tester.pump();

    expect(find.byType(BreedCard), findsNWidgets(2));
    expect(find.text('Abyssinian'), findsOneWidget);
    expect(repo.calls, 2);
  });
}
