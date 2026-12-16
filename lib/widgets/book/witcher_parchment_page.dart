import 'package:flutter/material.dart';

import '../../core/audio/witcher_audio.dart';
import '../../core/theme/witcher_colors.dart';
import '../../core/theme/witcher_typography.dart';
import 'witcher_book_theme.dart';

class WitcherParchmentPage extends StatelessWidget {
  final Widget child;
  final bool isLeftPage;
  final bool isRightPage;
  final String? chapterHeader;
  final String? folioNumber;
  final VoidCallback? onTurnPage;
  final String? turnPageLabel;
  final bool isTurnBackwards;

  const WitcherParchmentPage({
    super.key,
    required this.child,
    this.isLeftPage = false,
    this.isRightPage = false,
    this.chapterHeader,
    this.folioNumber,
    this.onTurnPage,
    this.turnPageLabel,
    this.isTurnBackwards = false,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = !isLeftPage && !isRightPage;

    return Container(
      decoration: WitcherBookTheme.parchmentDecoration(
        isLeftPage: isLeftPage,
        isRightPage: isRightPage,
      ),
      child: Stack(
        children: [
          // Main page contents with header & footer
          Padding(
            padding: EdgeInsets.only(
              left: isLeftPage ? 26 : (isRightPage ? 44 : 12),
              right: isRightPage ? 26 : (isLeftPage ? 44 : 12),
              top: isMobile ? 8 : 12,
              bottom: isMobile ? 8 : 12,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Page Header with Chapter Title
                if (chapterHeader != null) ...[
                  Row(
                    mainAxisAlignment: isLeftPage
                        ? MainAxisAlignment.start
                        : (isRightPage
                              ? MainAxisAlignment.end
                              : MainAxisAlignment.center),
                    children: [
                      Flexible(
                        child: Text(
                          chapterHeader!.toUpperCase(),
                          style: WitcherTypography.parchmentFolio.copyWith(
                            color: const Color(0xFF432F20),
                            fontSize: 10,
                            letterSpacing: 2.0,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  WitcherBookTheme.buildOrnamentalDivider(height: 12),
                  const SizedBox(height: 6),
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

                // Page Footer (Folio & Navigation Page Curl Trigger)
                const SizedBox(height: 6),
                WitcherBookTheme.buildOrnamentalDivider(height: 12),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (isLeftPage && onTurnPage != null)
                      _buildPageTurnTrigger(
                        label: turnPageLabel ?? '⮜ PREV CHAPTER',
                        onTap: onTurnPage!,
                        isBackwards: true,
                      )
                    else if (isLeftPage && folioNumber != null)
                      Flexible(
                        child: Text(
                          folioNumber!.toUpperCase(),
                          style: WitcherTypography.parchmentFolio.copyWith(
                            color: const Color(0xFF432F20),
                          ),
                        ),
                      )
                    else
                      const SizedBox.shrink(),

                    if (folioNumber != null &&
                        (!isLeftPage || onTurnPage != null))
                      Flexible(
                        child: Text(
                          folioNumber!.toUpperCase(),
                          style: WitcherTypography.parchmentFolio.copyWith(
                            color: const Color(0xFF432F20),
                          ),
                        ),
                      ),

                    if (isRightPage && onTurnPage != null)
                      _buildPageTurnTrigger(
                        label: turnPageLabel ?? 'NEXT CHAPTER ⮞',
                        onTap: onTurnPage!,
                        isBackwards: false,
                      )
                    else if (!isLeftPage && !isRightPage && onTurnPage != null)
                      _buildPageTurnTrigger(
                        label:
                            turnPageLabel ??
                            (isTurnBackwards ? '⮜ PREV' : 'NEXT ⮞'),
                        onTap: onTurnPage!,
                        isBackwards: isTurnBackwards,
                      )
                    else
                      const SizedBox.shrink(),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageTurnTrigger({
    required String label,
    required VoidCallback onTap,
    required bool isBackwards,
  }) {
    return _PageTurnButton(
      label: label,
      onTap: onTap,
      isBackwards: isBackwards,
    );
  }
}

class _PageTurnButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final bool isBackwards;

  const _PageTurnButton({
    required this.label,
    required this.onTap,
    required this.isBackwards,
  });

  @override
  State<_PageTurnButton> createState() => _PageTurnButtonState();
}

class _PageTurnButtonState extends State<_PageTurnButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) {
        setState(() => _isHovered = true);
        WitcherAudio.hover();
      },
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () {
          WitcherAudio.pageFlip();
          widget.onTap();
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: _isHovered
                ? const Color(0xFF7A5812).withValues(alpha: 0.18)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(2),
            border: Border.all(
              color: _isHovered ? const Color(0xFF7A5812) : Colors.transparent,
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: WitcherTypography.parchmentFolio.copyWith(
                  color: _isHovered
                      ? const Color(0xFF6B1914)
                      : WitcherColors.inkPrimary,
                  fontWeight: FontWeight.w700,
                  fontSize: 10.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
