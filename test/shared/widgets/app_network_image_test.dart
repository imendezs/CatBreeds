import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:catbreeds/shared/widgets/atoms/app_network_image.dart';

void main() {
  testWidgets('shows fallback icon when imageUrl is null', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: AppNetworkImage(imageUrl: null, height: 80)),
      ),
    );

    expect(find.byIcon(Icons.pets), findsOneWidget);
  });

  testWidgets('shows loading widget when imageUrl is provided', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AppNetworkImage(
            imageUrl: 'https://example.com/cat.jpg',
            height: 80,
          ),
        ),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
