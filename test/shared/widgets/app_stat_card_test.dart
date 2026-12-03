import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:catbreeds/shared/widgets/molecules/app_stat_card.dart';

void main() {
  testWidgets('displays icon, label and value', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AppStatCard(
            icon: Icons.location_on_outlined,
            label: 'Origin',
            value: 'Egypt',
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.location_on_outlined), findsOneWidget);
    expect(find.text('Origin'), findsOneWidget);
    expect(find.text('Egypt'), findsOneWidget);
  });

  testWidgets('label and value are single-line with ellipsis', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AppStatCard(
            icon: Icons.location_on_outlined,
            label: 'A very long label that should never wrap to two lines',
            value: 'A very long value that should never wrap to two lines',
          ),
        ),
      ),
    );

    final label = tester.widget<Text>(
      find.text('A very long label that should never wrap to two lines'),
    );
    final value = tester.widget<Text>(
      find.text('A very long value that should never wrap to two lines'),
    );

    for (final text in [label, value]) {
      expect(text.maxLines, 1);
      expect(text.overflow, TextOverflow.ellipsis);
    }
  });
}
