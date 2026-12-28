import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:anshul_portfolio/main.dart';

void main() {
  testWidgets('Witcher Portfolio smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const AnshulPortfolioApp());
    expect(find.byType(AnshulPortfolioApp), findsOneWidget);
  });

  for (final width in [320.0, 390.0, 1200.0]) {
    testWidgets('Direct project entry at $width', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 800);
      addTearDown(tester.view.reset);
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(const AnshulPortfolioApp());
      expect(find.text('Resume'), findsOneWidget);
      expect(find.text('Contact'), findsOneWidget);
      await tester.ensureVisible(find.text('Projects'));
      await tester.tap(find.text('Projects'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump();
      expect(find.text('METHOD & EVALUATION'), findsOneWidget);
      expect(find.text('Next page'), findsOneWidget);
      expect(find.text('ONGOING'), findsOneWidget);
      expect(find.text('COMPLETED'), findsNWidgets(3));
      final infra = find.text('CONTRACT: INFRAINTEL');
      await tester.ensureVisible(infra);
      await tester.tap(infra);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('IN DEVELOPMENT'), findsOneWidget);
    });
  }
  testWidgets('Contact opens directly and typing keeps the chapter open', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 760);
    addTearDown(tester.view.reset);
    addTearDown(() => tester.binding.setSurfaceSize(null));
    tester.binding.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(
      tester.binding.platformDispatcher.clearAccessibilityFeaturesTestValue,
    );
    await tester.pumpWidget(const AnshulPortfolioApp());
    await tester.ensureVisible(find.text('Contact'));
    await tester.tap(find.text('Contact'));
    await tester.pump();
    await tester.pump();
    expect(find.text('CONTACT ANSHUL'), findsOneWidget);
    await tester.showKeyboard(find.byType(TextField).first);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyE);
    await tester.pump();
    expect(find.text('CONTACT ANSHUL'), findsOneWidget);
  });

  testWidgets('Desktop cover, page turns and skill list', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1440, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const AnshulPortfolioApp());
    await tester.tap(find.textContaining('OPEN THE DIARY'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 550));
    await tester.tap(find.text('Skip'));
    await tester.pump();
    expect(find.text('Skip'), findsNothing);
    await tester.tap(find.text('Next page'));
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 430));
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();
    await tester.tap(find.text('Next page'));
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 430));
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();
    await tester.tap(find.text('List view'));
    await tester.pump();
    expect(find.text('Rune wheel'), findsOneWidget);
    await tester.tap(find.text('Previous page'));
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 650));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('METHOD & EVALUATION'), findsOneWidget);
  });
  testWidgets('Mobile scribe opens and closes', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 760);
    addTearDown(tester.view.reset);
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const AnshulPortfolioApp());
    await tester.tap(find.text('Projects'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump();
    await tester.tap(find.text('Index'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('Consult Dandelion'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.byType(TextField), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pump();
    expect(find.byType(TextField), findsNothing);
    await tester.pump(const Duration(milliseconds: 350));
    await tester.tap(find.text('Previous'));
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('This diary belongs to'), findsOneWidget);
    expect(find.text('Previous'), findsNothing);
  });
}
