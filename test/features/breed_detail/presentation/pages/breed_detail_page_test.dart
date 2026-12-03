import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:catbreeds/features/breed_detail/presentation/pages/breed_detail_page.dart';
import '../../../../fixtures/breed_fixtures.dart';

void main() {
  testWidgets('renders hero image and info panel', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: BreedDetailPage(breed: fakeBreed)),
    );

    expect(find.text('Abyssinian'), findsOneWidget);
    expect(find.byIcon(Icons.arrow_back_ios_new), findsOneWidget);
  });

  testWidgets('renders temperament section', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: BreedDetailPage(breed: fakeBreed)),
    );

    expect(find.text('Temperament'), findsOneWidget);
    expect(find.text('Active'), findsOneWidget);
    expect(find.text('Energetic'), findsOneWidget);
    expect(find.text('Independent'), findsOneWidget);
  });

  testWidgets('renders stacked layout on compact screens', (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(home: BreedDetailPage(breed: fakeBreed)),
    );

    final body = tester.widgetList<SafeArea>(find.byType(SafeArea))
        .firstWhere((s) => s.child is Row || s.child is Column);
    expect(body.child, isA<Column>());
  });

  testWidgets('renders two-pane layout on wide screens', (tester) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(home: BreedDetailPage(breed: fakeBreed)),
    );

    final body = tester.widgetList<SafeArea>(find.byType(SafeArea))
        .firstWhere((s) => s.child is Row || s.child is Column);
    expect(body.child, isA<Row>());
  });
}
