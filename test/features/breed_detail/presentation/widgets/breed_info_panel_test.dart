import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:catbreeds/features/breed_detail/presentation/widgets/breed_info_panel.dart';
import 'package:catbreeds/features/breeds/data/models/breed_model.dart';
import 'package:catbreeds/shared/widgets/molecules/app_stat_card.dart';
import '../../../../fixtures/breed_fixtures.dart';

void main() {
  Future<void> pumpPanel(WidgetTester tester, {required BreedModel breed}) {
    return tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: BreedInfoPanel(breed: breed),
          ),
        ),
      ),
    );
  }

  testWidgets('displays breed name', (tester) async {
    await pumpPanel(tester, breed: fakeBreed);
    expect(find.text('Abyssinian'), findsOneWidget);
  });

  testWidgets('displays stats cards', (tester) async {
    await pumpPanel(tester, breed: fakeBreed);

    expect(find.text('Origin'), findsOneWidget);
    expect(find.text('Life span'), findsOneWidget);
    expect(find.text('Weight'), findsOneWidget);
    expect(find.text('Height'), findsOneWidget);
  });

  testWidgets('displays temperament tags', (tester) async {
    await pumpPanel(tester, breed: fakeBreed);

    expect(find.text('Active'), findsOneWidget);
    expect(find.text('Energetic'), findsOneWidget);
    expect(find.text('Independent'), findsOneWidget);
  });

  testWidgets('hides weight and height cards when null', (tester) async {
    await pumpPanel(tester, breed: fakeBreed2);

    expect(find.text('Weight'), findsNothing);
    expect(find.text('Height'), findsNothing);
  });

  testWidgets('shows alt names when present', (tester) async {
    await pumpPanel(tester, breed: fakeBreed);
    expect(find.text('Aby'), findsOneWidget);
  });

  testWidgets('displays history section when present', (tester) async {
    await pumpPanel(tester, breed: fakeBreed);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('One of the oldest known cat breeds.'), findsOneWidget);
  });

  testWidgets('displays bred-for and perfect-for sections when present',
      (tester) async {
    const breed = BreedModel(
      id: 'x',
      name: 'Test',
      lifeSpan: '10',
      temperament: 'Calm',
      origin: 'Peru',
      countryCode: 'PE',
      description: 'Desc',
      bredFor: 'Companionship',
      perfectFor: 'Active families',
    );
    await pumpPanel(tester, breed: breed);

    expect(find.text('Bred for'), findsOneWidget);
    expect(find.text('Companionship'), findsOneWidget);
    expect(find.text('Perfect for'), findsOneWidget);
    expect(find.text('Active families'), findsOneWidget);
  });

  testWidgets('hides history section when null', (tester) async {
    await pumpPanel(tester, breed: fakeBreed2);
    expect(find.text('History'), findsNothing);
  });

  testWidgets('shows height card full-width when weight is null',
      (tester) async {
    const breed = BreedModel(
      id: 'x',
      name: 'Test',
      lifeSpan: '10',
      temperament: 'Calm',
      origin: 'Peru',
      countryCode: 'PE',
      description: 'Desc',
      height: '23-30',
    );
    await pumpPanel(tester, breed: breed);

    expect(find.text('Weight'), findsNothing);
    final heightCard = find.ancestor(
      of: find.text('Height'),
      matching: find.byType(AppStatCard),
    );
    expect(heightCard, findsOneWidget);
    expect(tester.getSize(heightCard).width, greaterThan(500));
  });

  testWidgets('hides origin card when origin and countryCode are empty',
      (tester) async {
    const breed = BreedModel(
      id: 'kell',
      name: 'Kellas Cat',
      lifeSpan: '1',
      temperament: 'Wild',
      origin: '',
      countryCode: '',
      description: 'Desc',
    );
    await pumpPanel(tester, breed: breed);

    expect(find.text('Origin'), findsNothing);
  });

  testWidgets('shows non-numeric metric raw without unit', (tester) async {
    const breed = BreedModel(
      id: 'kell',
      name: 'Kellas Cat',
      lifeSpan: '1',
      temperament: 'Wild',
      origin: '',
      countryCode: '',
      description: 'Desc',
      weight: 'Not appropriate with dogs',
    );
    await pumpPanel(tester, breed: breed);

    expect(find.text('Not appropriate with dogs'), findsOneWidget);
    expect(find.text('Not appropriate with dogs kg'), findsNothing);
  });

  testWidgets('shows weight card full-width when height is null',
      (tester) async {
    const breed = BreedModel(
      id: 'x',
      name: 'Test',
      lifeSpan: '10',
      temperament: 'Calm',
      origin: 'Peru',
      countryCode: 'PE',
      description: 'Desc',
      weight: '3.6-5.4',
    );
    await pumpPanel(tester, breed: breed);

    expect(find.text('Height'), findsNothing);
    final weightCard = find.ancestor(
      of: find.text('Weight'),
      matching: find.byType(AppStatCard),
    );
    expect(weightCard, findsOneWidget);
    expect(tester.getSize(weightCard).width, greaterThan(500));
  });
}
