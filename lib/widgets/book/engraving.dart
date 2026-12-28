import 'package:flutter/material.dart';

/// A three-by-three atlas. Fade white paper to reveal the parchment.
class Engraving extends StatefulWidget {
  final int index;
  final double size;
  const Engraving(this.index, {super.key, this.size = 150});
  @override
  State<Engraving> createState() => _EngravingState();
}

class _EngravingState extends State<Engraving> {
  bool hover = false;
  @override
  Widget build(BuildContext context) {
    final i = widget.index;
    return Center(
      child: MouseRegion(
        onEnter: (_) => setState(() => hover = true),
        onExit: (_) => setState(() => hover = false),
        child: AnimatedScale(
          scale: hover && !MediaQuery.disableAnimationsOf(context) ? 1.045 : 1,
          duration: const Duration(milliseconds: 220),
          child: SizedBox.square(
            dimension: widget.size,
            child: ClipRect(
              child: OverflowBox(
                maxWidth: widget.size * 3,
                maxHeight: widget.size * 3,
                alignment: Alignment((i % 3) - 1.0, (i ~/ 3) - 1.0),
                child: ColorFiltered(
                  colorFilter: const ColorFilter.matrix([
                    .74,
                    0,
                    0,
                    0,
                    0,
                    0,
                    .62,
                    0,
                    0,
                    0,
                    0,
                    0,
                    .45,
                    0,
                    0,
                    -.28,
                    -.58,
                    -.14,
                    1,
                    0,
                  ]),
                  child: Image.asset(
                    'assets/book/plates.png',
                    width: widget.size * 3,
                    height: widget.size * 3,
                    excludeFromSemantics: true,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
