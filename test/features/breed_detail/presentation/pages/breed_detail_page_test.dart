import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:catbreeds/core/router/app_router.dart';
import 'package:catbreeds/core/network/app_error.dart';
import 'package:catbreeds/features/breed_detail/presentation/pages/breed_detail_page.dart';
import 'package:catbreeds/shared/models/breed_model.dart';
import 'package:catbreeds/features/breed_detail/data/repositories/breed_detail_repository.dart';
import 'package:catbreeds/shared/widgets/atoms/app_loading_widget.dart';
import '../../../../fixtures/breed_fixtures.dart';
import '../../../../fixtures/fake_breed_detail_repository.dart';

Widget _pumpable([FakeBreedDetailRepository? repository]) {
  return ProviderScope(
    retry: (_, _) => null,
    overrides: [
      breedDetailRepositoryProvider
          .overrideWithValue(repository ?? const FakeBreedDetailRepository()),
    ],
    child: const MaterialApp(home: BreedDetailPage(breedId: 'abys')),
  );
}

class _CountingRepository extends FakeBreedDetailRepository {
  _CountingRepository({this.failOnce = false});

  final bool failOnce;
  int detailCalls = 0;

  @override
  Future<BreedModel> getBreedById(String id) {
    detailCalls++;
    if (failOnce && detailCalls == 1) {
      return Future.error('no internet');
    }
    return super.getBreedById(id);
  }
}

void main() {
  testWidgets('shows loading while fetching', (tester) async {
    await tester.pumpWidget(_pumpable());
    expect(find.byType(AppLoadingWidget), findsOneWidget);

    await tester.pump();
    expect(find.text('Abyssinian'), findsOneWidget);
  });

  testWidgets('renders hero image and info panel', (tester) async {
    await tester.pumpWidget(_pumpable());
    await tester.pump();

    expect(find.text('Abyssinian'), findsOneWidget);
    expect(find.byIcon(Icons.arrow_back_ios_new), findsOneWidget);
  });

  testWidgets('renders temperament section', (tester) async {
    await tester.pumpWidget(_pumpable());
    await tester.pump();

    expect(find.text('Temperament'), findsOneWidget);
    expect(find.text('Active'), findsOneWidget);
    expect(find.text('Energetic'), findsOneWidget);
    expect(find.text('Independent'), findsOneWidget);
  });

  testWidgets('renders stacked layout on compact screens', (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_pumpable());
    await tester.pump();

    expect(
      find.byWidgetPredicate(
        (w) => w is Column && w.children.length == 2 && w.children.last is Expanded,
      ),
      findsOneWidget,
    );
  });

  testWidgets('shows error with back button when fetch fails', (tester) async {
    await tester.pumpWidget(
      _pumpable(const FakeBreedDetailRepository(fakeBreeds, 'error')),
    );
    await tester.pump();

    expect(find.text('error'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
    expect(find.byIcon(Icons.arrow_back_ios_new), findsOneWidget);
  });

  testWidgets('shows friendly message for AppError', (tester) async {
    await tester.pumpWidget(
      _pumpable(
        const FakeBreedDetailRepository(
          fakeBreeds,
          AppError('This content is not available right now.'),
        ),
      ),
    );
    await tester.pump();

    expect(
      find.text('This content is not available right now.'),
      findsOneWidget,
    );
    expect(find.byIcon(Icons.arrow_back_ios_new), findsOneWidget);
  });

  testWidgets('recovers breed after retry', (tester) async {
    final repo = _CountingRepository(failOnce: true);
    await tester.pumpWidget(_pumpable(repo));
    await tester.pump();

    expect(find.text('no internet'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pump();
    await tester.pump();

    expect(find.text('Abyssinian'), findsOneWidget);
    expect(repo.detailCalls, 2);
  });

  testWidgets('tapping back button pops to previous screen', (tester) async {
    final router = GoRouter(
      initialLocation: AppRoutes.breedDetailPath('abys'),
      routes: [
        GoRoute(
          path: AppRoutes.breeds,
          builder: (_, _) => const Scaffold(body: Text('home')),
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
          breedDetailRepositoryProvider
              .overrideWithValue(const FakeBreedDetailRepository()),
        ],
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(find.text('Abyssinian'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back_ios_new));
    await tester.pump();
    await tester.pump();
    expect(find.text('Abyssinian'), findsNothing);
    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('refetches breed when page is re-entered', (tester) async {
    final repo = _CountingRepository();

    await tester.pumpWidget(_pumpable(repo));
    await tester.pump();
    expect(repo.detailCalls, 1);

    await tester.pumpWidget(const SizedBox());
    await tester.pump();

    await tester.pumpWidget(_pumpable(repo));
    await tester.pump();
    expect(repo.detailCalls, 2);
  });

  testWidgets('renders two-pane layout on wide screens', (tester) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_pumpable());
    await tester.pump();

    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Row &&
            w.children.length == 2 &&
            w.children.every((c) => c is Expanded),
      ),
      findsOneWidget,
    );
  });
}
