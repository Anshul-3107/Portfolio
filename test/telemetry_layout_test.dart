import 'package:anshul_portfolio/widgets/leetcode_telemetry_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('LeetCode card fits compact and split book layouts', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(900, 1400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    for (final width in [240.0, 310.0, 520.0, 620.0, 670.0, 840.0]) {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: SizedBox(
                width: width,
                child: const LeetCodeTelemetryCard(),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'Card width $width');
      expect(find.text('Anshul Arohi'), findsOneWidget);
    }
  });
}
