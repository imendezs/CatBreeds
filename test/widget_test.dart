import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:catbreeds/features/breeds/data/repositories/breeds_repository.dart';
import 'package:catbreeds/main.dart';
import 'fixtures/fake_breeds_repository.dart';

void main() {
  testWidgets('App renders splash and navigates to breeds list',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          breedsRepositoryProvider
              .overrideWithValue(const FakeBreedsRepository([])),
        ],
        child: const CatBreedsApp(),
      ),
    );
    expect(find.byType(MaterialApp), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text('No breeds available'), findsOneWidget);
  });
}
