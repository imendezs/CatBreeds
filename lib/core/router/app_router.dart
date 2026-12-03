import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'app_transitions.dart';
import '../../features/breeds/data/models/breed_model.dart';
import '../../features/breeds/presentation/pages/breeds_page.dart';
import '../../features/breed_detail/presentation/pages/breed_detail_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';

class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String breeds = '/breeds';
  static const String breedDetail = '/breeds/:id';

  static String breedDetailPath(String id) => '/breeds/$id';
}

final routerProvider = Provider<GoRouter>((_) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: AppRoutes.breeds,
        builder: (context, state) => const BreedsPage(),
      ),
      GoRoute(
        path: AppRoutes.breedDetail,
        redirect: (context, state) =>
            state.extra is! BreedModel ? AppRoutes.breeds : null,
        pageBuilder: (context, state) => AppTransitions.slide(
          state,
          BreedDetailPage(breed: state.extra as BreedModel),
        ),
      ),
    ],
  );
});
