import 'package:flutter/material.dart';

import '../../core/theme/witcher_typography.dart';

class WitcherBookTheme {
  static BoxDecoration parchmentDecoration({
    bool isLeftPage = false,
    bool isRightPage = false,
  }) {
    // Keep the worn margins visible even on narrow or extra-wide pages.
    final leaf = isLeftPage ? 'left' : (isRightPage ? 'right' : 'single');
    return BoxDecoration(
      color: const Color(0xFFDBC396),
      image: DecorationImage(
        image: AssetImage('assets/book/$leaf.webp'),
        fit: BoxFit.fill,
        opacity: 0.82,
      ),
    );
  }

  static const fieldFill = Color(0xD9F7E6C3);
  static const tagFill = Color(0xBBDAC092);

  // A translucent wash preserves the grain beneath the writing.
  static BoxDecoration cardInsetDecoration({
    bool isInteractive = false,
    bool isHovered = false,
    bool isSelected = false,
  }) {
    final active = isSelected || isHovered;
    return BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: active
            ? const [Color(0xE6FFEDC6), Color(0xC9E6C58C)]
            : const [Color(0xBEF9E8C4), Color(0xA6E6CA97)],
      ),
      borderRadius: BorderRadius.circular(3),
      border: Border.all(
        color: isSelected
            ? const Color(0xFF6B1914)
            : (isHovered ? const Color(0xFF755B20) : const Color(0x996E4E27)),
        width: active ? 1.4 : 1,
      ),
      boxShadow: [
        BoxShadow(
          color: const Color(0x1D45250C),
          blurRadius: isHovered ? 5 : 3,
          offset: Offset(0, isHovered ? 2 : 1),
        ),
      ],
    );
  }

  static Widget passage(Widget child) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
    decoration: cardInsetDecoration(),
    child: child,
  );

  // Manuscript Divider Line with Calligraphic Diamond
  static Widget buildOrnamentalDivider({
    String symbol = '❖',
    Color? color,
    double height = 20,
  }) {
    final activeColor = color ?? const Color(0xFF7A5812);
    return SizedBox(
      height: height,
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.transparent,
                    activeColor.withValues(alpha: 0.65),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              symbol,
              style: TextStyle(color: activeColor, fontSize: 10),
            ),
          ),
          Expanded(
            child: Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    activeColor.withValues(alpha: 0.65),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Drop Cap Builder (Illuminated initial letter with faded iron-gall ink)
  static Widget buildDropCap(String letter, String restOfWord) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Container(
          margin: const EdgeInsets.only(right: 6),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFFC7B58E),
            border: Border.all(color: const Color(0xFF6B1914), width: 1.5),
            borderRadius: BorderRadius.circular(2),
            boxShadow: const [
              BoxShadow(
                color: Color(0x321D1206),
                blurRadius: 3,
                offset: Offset(1, 1),
              ),
            ],
          ),
          child: Text(
            letter,
            style: WitcherTypography.parchmentDropCap.copyWith(
              color: const Color(0xFF6B1914),
            ),
          ),
        ),
        Flexible(
          child: Text(
            restOfWord,
            style: WitcherTypography.parchmentBody.copyWith(
              height: 1.3,
              color: const Color(0xFF6B1914),
              fontSize: 20,
            ),
          ),
        ),
      ],
    );
  }
}
