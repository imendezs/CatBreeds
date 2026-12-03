import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:catbreeds/shared/widgets/molecules/app_search_bar.dart';

void main() {
  testWidgets('displays hint text', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppSearchBar(hintText: 'Search breed...', onChanged: (_) {}),
        ),
      ),
    );

    expect(find.text('Search breed...'), findsOneWidget);
    expect(find.byIcon(Icons.search), findsOneWidget);
  });

  testWidgets('calls onChanged when user types', (tester) async {
    String? lastQuery;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppSearchBar(
            hintText: 'Search...',
            onChanged: (q) => lastQuery = q,
          ),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), 'abyssinian');
    expect(lastQuery, 'abyssinian');
  });

  testWidgets('shows clear button when text is not empty', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppSearchBar(hintText: 'Search...', onChanged: (_) {}),
        ),
      ),
    );

    expect(find.byIcon(Icons.clear), findsNothing);

    await tester.enterText(find.byType(TextField), 'ab');
    await tester.pump();

    expect(find.byIcon(Icons.clear), findsOneWidget);
  });

  testWidgets('clear button empties text and calls onChanged', (tester) async {
    String? lastQuery;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppSearchBar(
            hintText: 'Search...',
            onChanged: (q) => lastQuery = q,
          ),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), 'ab');
    await tester.pump();
    await tester.tap(find.byIcon(Icons.clear));
    await tester.pump();

    expect(lastQuery, '');
  });

  testWidgets('unfocuses field when tapping outside', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              AppSearchBar(hintText: 'Search...', onChanged: (_) {}),
              ElevatedButton(onPressed: () {}, child: const Text('Other')),
            ],
          ),
        ),
      ),
    );

    await tester.tap(find.byType(TextField));
    await tester.pump();

    final fieldFocus = FocusManager.instance.primaryFocus!;
    expect(fieldFocus.hasFocus, isTrue);

    await tester.tap(find.byType(ElevatedButton));
    await tester.pump();

    expect(fieldFocus.hasFocus, isFalse);
  });
}
