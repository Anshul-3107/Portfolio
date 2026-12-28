import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:anshul_portfolio/widgets/book/spreads/character_spread.dart';
import 'package:anshul_portfolio/widgets/book/spreads/contracts_spread.dart';
import 'package:anshul_portfolio/widgets/book/spreads/signs_spread.dart';
import 'package:anshul_portfolio/widgets/book/spreads/notice_board_spread.dart';
import 'package:anshul_portfolio/widgets/book/spreads/glossary_spread.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    final font = FontLoader('Merienda')
      ..addFont(rootBundle.load('assets/fonts/Merienda.ttf'));
    await font.load();
  });
  for (final width in [320.0, 390.0, 768.0, 920.0, 1440.0, 1536.0]) {
    final desktop = width > 900;
    void noop() {}
    final chapters = [
      CharacterSpread(
        isDesktop: desktop,
        onNavigateToContracts: noop,
        onNavigateToNoticeBoard: noop,
      ),
      ContractsSpread(
        isDesktop: desktop,
        onTurnPrevious: noop,
        onTurnNext: noop,
      ),
      SignsSpread(isDesktop: desktop, onTurnPrevious: noop, onTurnNext: noop),
      NoticeBoardSpread(
        isDesktop: desktop,
        onTurnPrevious: noop,
        onTurnNext: noop,
      ),
      GlossarySpread(
        isDesktop: desktop,
        onTurnPrevious: noop,
        onTurnToBeginning: noop,
      ),
    ];
    for (final chapter in chapters) {
      testWidgets('chapter ${chapter.runtimeType} at $width', (tester) async {
        await tester.binding.setSurfaceSize(Size(width, 800));
        addTearDown(() => tester.binding.setSurfaceSize(null));
        await tester.pumpWidget(MaterialApp(home: Scaffold(body: chapter)));
        await tester.pump();
        expect(tester.takeException(), isNull);
      });
    }
  }
}
