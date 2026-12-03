import 'package:flutter_test/flutter_test.dart';
import 'package:catbreeds/core/router/app_router.dart';

void main() {
  test('breedDetailPath builds correct path', () {
    expect(AppRoutes.breedDetailPath('abys'), '/breeds/abys');
    expect(AppRoutes.breedDetailPath('aege'), '/breeds/aege');
  });

  test('AppRoutes constants are correct', () {
    expect(AppRoutes.splash, '/');
    expect(AppRoutes.breeds, '/breeds');
    expect(AppRoutes.breedDetail, '/breeds/:id');
  });
}
