import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('The diary spread has two square leaves and a matching cover', () async {
    for (final entry in {'diary': 2, 'cover': 1}.entries) {
      final data = await rootBundle.load('assets/book/${entry.key}.png');
      final image = await decodeImageFromList(Uint8List.sublistView(data));
      expect(image.width, image.height * entry.value);
      image.dispose();
    }
  });
}
