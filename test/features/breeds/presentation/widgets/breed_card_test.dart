import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:catbreeds/features/breeds/data/models/breed_model.dart';
import 'package:catbreeds/features/breeds/presentation/widgets/breed_card.dart';
import '../../../../fixtures/breed_fixtures.dart';

void main() {
  testWidgets('displays breed name, origin and group', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BreedCard(breed: fakeBreed, onTap: () {}),
        ),
      ),
    );

    expect(find.text('Abyssinian'), findsOneWidget);
    expect(find.text('Egypt'), findsOneWidget);
    expect(find.text('Short-haired'), findsOneWidget);
  });

  testWidgets('hides breed group row when null', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BreedCard(breed: fakeBreed2, onTap: () {}),
        ),
      ),
    );

    expect(find.byIcon(Icons.category_outlined), findsNothing);
  });

  testWidgets('hides origin row when origin is empty', (tester) async {
    const breed = BreedModel(
      id: 'kell',
      name: 'Kellas Cat',
      lifeSpan: '1',
      temperament: 'Wild',
      origin: '',
      countryCode: '',
      description: 'Desc',
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BreedCard(breed: breed, onTap: () {}),
        ),
      ),
    );

    expect(find.text('Kellas Cat'), findsOneWidget);
    expect(find.byIcon(Icons.location_on_outlined), findsNothing);
  });

  testWidgets('calls onTap when tapped', (tester) async {
    var tapped = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BreedCard(breed: fakeBreed, onTap: () => tapped = true),
        ),
      ),
    );

    await tester.tap(find.byType(BreedCard));
    expect(tapped, isTrue);
  });
}
