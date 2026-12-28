import 'package:flutter/material.dart';

import 'witcher_book_frame.dart';

class WitcherParchmentPage extends StatelessWidget {
  final Widget child;
  final bool isLeftPage;
  final bool isRightPage;
  final String? chapterHeader;
  final String? folioNumber;
  final VoidCallback? onTurnPage;

  const WitcherParchmentPage({
    super.key,
    required this.child,
    this.isLeftPage = false,
    this.isRightPage = false,
    this.chapterHeader,
    this.folioNumber,
    this.onTurnPage,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = !isLeftPage && !isRightPage;

    return LayoutBuilder(
      builder: (context, box) {
        final outer = box.maxWidth * (isMobile ? .075 : .176);
        final inner = box.maxWidth * .055;
        final vertical = box.maxHeight * .083;
        return Stack(
          fit: StackFit.expand,
          children: [
            // Sample opposite halves of the same spread so the sewing meets exactly.
            ClipRect(
              child: FractionallySizedBox(
                widthFactor: isMobile ? 2.25 : 2,
                alignment: isMobile
                    ? const Alignment(.8, 0)
                    : isLeftPage
                    ? Alignment.centerLeft
                    : Alignment.centerRight,
                child: Image.asset(
                  'assets/book/diary.png',
                  excludeFromSemantics: true,
                  fit: BoxFit.fill,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                isLeftPage ? outer : inner,
                vertical,
                isLeftPage ? inner : outer,
                vertical,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (chapterHeader != null) ...[
                    Transform.rotate(
                      angle: isLeftPage ? -.018 : .012,
                      child: Row(
                        children: [
                          if (isLeftPage) SizedBox(width: box.maxWidth * .086),
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                chapterHeader!,
                                style: const TextStyle(
                                  fontFamily: 'Caveat',
                                  color: Color(0xff522c19),
                                  fontSize: 26,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          if (isLeftPage)
                            const Text(
                              'Vellore',
                              style: TextStyle(
                                fontFamily: 'Caveat',
                                fontSize: 20,
                                color: Color(0xff814c30),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const Divider(height: 10, color: Color(0x755e331a)),
                  ],
                  // Scrollable Content Leaf
                  Expanded(
                    child: Theme(
                      data: Theme.of(context).copyWith(
                        scrollbarTheme: ScrollbarThemeData(
                          thumbColor: WidgetStateProperty.all(
                            const Color(0xFF7A5812).withValues(alpha: 0.4),
                          ),
                          radius: const Radius.circular(2),
                          thickness: WidgetStateProperty.all(4),
                        ),
                      ),
                      child: child,
                    ),
                  ),

                  const Divider(height: 8, color: Color(0x66542e19)),
                  _footer(context, isMobile),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _footer(BuildContext context, bool mobile) {
    final frame = context.findAncestorWidgetOfExactType<WitcherBookFrame>();
    final last = frame?.selectedIndex == 4;
    final previous = mobile && frame != null && frame.selectedIndex > 0;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (previous)
          Flexible(
            child: _Turn(
              'Previous',
              true,
              () => frame.onTabSelected(frame.selectedIndex - 1),
            ),
          ),
        if (isLeftPage && onTurnPage != null)
          Flexible(child: _Turn('Previous page', true, onTurnPage!)),
        if (!mobile)
          Text(
            folioNumber ?? '',
            style: const TextStyle(
              fontFamily: 'Caveat',
              fontSize: 18,
              color: Color(0xff432f20),
            ),
          ),
        if (frame != null && !isRightPage) frame.indexMenu(),
        if (!isLeftPage && onTurnPage != null)
          Flexible(
            child: _Turn(last ? 'First page' : 'Next page', false, onTurnPage!),
          ),
      ],
    );
  }
}

class _Turn extends StatelessWidget {
  final String label;
  final bool back;
  final VoidCallback tap;
  const _Turn(this.label, this.back, this.tap);
  @override
  Widget build(BuildContext context) {
    final arrow = Icon(back ? Icons.west : Icons.east, size: 24);
    return TextButton(
      onPressed: tap,
      style: TextButton.styleFrom(
        foregroundColor: const Color(0xff682619),
        padding: const EdgeInsets.symmetric(horizontal: 4),
        minimumSize: const Size(44, 44),
      ),
      child: FittedBox(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (back) arrow,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Text(
                label,
                style: const TextStyle(
                  fontFamily: 'Caveat',
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (!back) arrow,
          ],
        ),
      ),
    );
  }
}
