import 'package:anshul_portfolio/widgets/book/witcher_book_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'Desktop leaves and mobile page use distinct bundled parchment',
    () async {
      final pages = [
        WitcherBookTheme.parchmentDecoration(isLeftPage: true),
        WitcherBookTheme.parchmentDecoration(isRightPage: true),
        WitcherBookTheme.parchmentDecoration(),
      ];
      final paths = <String>{};
      for (final page in pages) {
        final asset = page.image!.image as AssetImage;
        paths.add(asset.assetName);
        final data = await rootBundle.load(asset.assetName);
        final image = await decodeImageFromList(Uint8List.sublistView(data));
        image.dispose();
      }
      expect(paths, hasLength(3));
    },
  );
}
