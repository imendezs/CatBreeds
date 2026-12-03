import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:catbreeds/shared/widgets/molecules/app_empty_widget.dart';

void main() {
  testWidgets('displays message and default icon', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: AppEmptyWidget(message: 'No results')),
      ),
    );

    expect(find.text('No results'), findsOneWidget);
    expect(find.byIcon(Icons.search_off), findsOneWidget);
  });

  testWidgets('displays subtitle when provided', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AppEmptyWidget(
            message: 'No results',
            subtitle: 'Try a different name',
          ),
        ),
      ),
    );

    expect(find.text('Try a different name'), findsOneWidget);
  });

  testWidgets('hides subtitle when not provided', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: AppEmptyWidget(message: 'No results')),
      ),
    );

    expect(
      tester.widgetList<Text>(find.byType(Text)).length,
      1,
    );
  });
}
