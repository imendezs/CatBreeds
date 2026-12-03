import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:catbreeds/features/splash/presentation/pages/splash_page.dart';

void main() {
  testWidgets('displays logo and title', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SplashPage()));

    expect(find.byIcon(Icons.pets), findsOneWidget);
    expect(find.text('Cat Breeds'), findsOneWidget);
  });
}
