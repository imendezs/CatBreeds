import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:catbreeds/shared/widgets/atoms/app_loading_widget.dart';

void main() {
  testWidgets('displays CircularProgressIndicator', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: AppLoadingWidget())),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
