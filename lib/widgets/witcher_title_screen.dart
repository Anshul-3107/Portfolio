import 'package:flutter/material.dart';

import '../core/audio/witcher_audio.dart';
import '../core/theme/witcher_colors.dart';

import 'ember_particles.dart';
import 'witcher_divider.dart';

import 'witcher_medallion.dart';

class WitcherTitleScreen extends StatefulWidget {
  final VoidCallback onEnter;
  final ValueChanged<int> onOpenChapter;

  const WitcherTitleScreen({
    super.key,
    required this.onEnter,
    required this.onOpenChapter,
  });

  @override
  State<WitcherTitleScreen> createState() => _WitcherTitleScreenState();
}

class _WitcherTitleScreenState extends State<WitcherTitleScreen> {
  Alignment view = Alignment.center;
  void enter() {
    if (WitcherAudio.isEnabled) {
      WitcherAudio.sword();
      WitcherAudio.startAmbient();
    }
    widget.onEnter();
  }

  @override
  Widget build(BuildContext context) {
    final small = MediaQuery.sizeOf(context).width < 650;
    final still = MediaQuery.disableAnimationsOf(context);
    const gold = Color(0xffedd19b);
    return MouseRegion(
      onHover: small || still
          ? null
          : (event) {
              final size = MediaQuery.sizeOf(context);
              setState(
                () => view = Alignment(
                  (event.position.dx / size.width - .5) * .48,
                  (event.position.dy / size.height - .5) * .48,
                ),
              );
            },
      child: Stack(
        fit: StackFit.expand,
        children: [
          const ColoredBox(color: Color(0xff0b0c0e)),
          AnimatedSlide(
            duration: const Duration(milliseconds: 450),
            offset: Offset(view.x * .1, view.y * .1),
            child: Transform.scale(
              scale: 1.06,
              child: Image.asset(
                'assets/book/study.png',
                fit: BoxFit.cover,
                excludeFromSemantics: true,
              ),
            ),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                radius: .84,
                colors: [
                  Color(0xcb080708),
                  Color(0x65090605),
                  Color(0x99040202),
                ],
              ),
            ),
          ),
          EmberParticles(
            particleCount: small ? 14 : 44,
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: small ? 16 : 36,
                  vertical: 60,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    WitcherMedallion(size: small ? 82 : 124),
                    const SizedBox(height: 25),
                    const Text(
                      'FIELD  DIARY   ·   VELLORE',
                      style: TextStyle(
                        color: gold,
                        fontSize: 12,
                        letterSpacing: 4,
                      ),
                    ),
                    const SizedBox(height: 12),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: ShaderMask(
                        shaderCallback: (r) => const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0xffffeed0),
                            Color(0xfff6d696),
                            Color(0xffb58138),
                          ],
                        ).createShader(r),
                        child: const Text(
                          'ANSHUL OF AI',
                          style: TextStyle(
                            fontFamily: 'Cinzel',
                            color: Colors.white,
                            fontSize: 78,
                            letterSpacing: 6,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const _TitleDivider(),
                    const Text(
                      'Anshul Arohi',
                      style: TextStyle(
                        color: Color(0xfffff4df),
                        fontFamily: 'Garamond',
                        fontSize: 34,
                      ),
                    ),
                    const Text(
                      'AI/ML Engineer  ·  Python Developer',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: gold,
                        fontFamily: 'Garamond',
                        fontSize: 21,
                      ),
                    ),
                    const SizedBox(height: 34),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: const Color(0xdd40161a),
                        foregroundColor: gold,
                        side: const BorderSide(color: gold),
                        shape: const BeveledRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(9)),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 19,
                        ),
                      ),
                      onPressed: enter,
                      child: const FittedBox(
                        child: Text(
                          '◆   OPEN THE DIARY   ◆',
                          style: TextStyle(
                            fontFamily: 'Cinzel',
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: small ? 0 : 16,
                      children: [
                        for (final a in [
                          ('Resume', -1),
                          ('Projects', 1),
                          ('Contact', 3),
                        ])
                          TextButton(
                            style: TextButton.styleFrom(
                              foregroundColor: gold,
                              textStyle: const TextStyle(
                                fontFamily: 'Cinzel',
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            onPressed: () => a.$2 < 0
                                ? WitcherAudio.downloadResume()
                                : widget.onOpenChapter(a.$2),
                            child: Text(a.$1),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 10,
            right: 12,
            child: SafeArea(
              child: TextButton.icon(
                style: TextButton.styleFrom(
                  foregroundColor: gold,
                  backgroundColor: Colors.black54,
                ),
                onPressed: () => setState(WitcherAudio.toggleAudio),
                icon: Icon(
                  WitcherAudio.isEnabled ? Icons.volume_up : Icons.volume_off,
                ),
                label: Text(WitcherAudio.isEnabled ? 'Sound on' : 'Sound off'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TitleDivider extends StatelessWidget {
  const _TitleDivider();
  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: const BoxConstraints(maxWidth: 340),
    child: const WitcherDivider(symbol: '◆', height: 38),
  );
}

class OpeningBook extends StatefulWidget {
  final VoidCallback done;
  const OpeningBook({super.key, required this.done});
  @override
  State<OpeningBook> createState() => _OpeningBookState();
}

class _OpeningBookState extends State<OpeningBook>
    with SingleTickerProviderStateMixin {
  late final AnimationController turn;
  @override
  void initState() {
    super.initState();
    turn =
        AnimationController(
            vsync: this,
            duration: const Duration(milliseconds: 1650),
          )
          ..forward().then((_) {
            if (mounted) widget.done();
          });
  }

  @override
  void dispose() {
    turn.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: turn,
    builder: (context, _) {
      final t = turn.value;
      return Stack(
        fit: StackFit.expand,
        children: [
          ColoredBox(color: Colors.black.withValues(alpha: (1 - t) * .93)),
          for (int i = 3; i >= 0; i--)
            Builder(
              builder: (_) {
                final p = Curves.easeInOutCubic.transform(
                  ((t - .1 - i * .09) / .62).clamp(0, 1),
                );
                if (p >= 1) return const SizedBox.shrink();
                return Transform.scale(
                  scale: .72 + .28 * t,
                  child: FractionallySizedBox(
                    widthFactor: .5,
                    alignment: Alignment.centerRight,
                    child: Transform(
                      alignment: Alignment.centerLeft,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, .0005)
                        ..rotateY(-3.14159 * p),
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 14),
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                              i == 0
                                  ? 'assets/book/cover.png'
                                  : 'assets/book/patina.png',
                            ),
                            fit: BoxFit.fill,
                          ),
                          color: i == 0
                              ? const Color(0xff391d16)
                              : const Color(0xffdfc799),
                          border: Border.all(
                            color: WitcherColors.gold,
                            width: 0.5,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: i == 0
                            ? Stack(
                                alignment: Alignment.center,
                                children: [
                                  const Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      WitcherMedallion(size: 100),
                                      Text(
                                        'Anshul’s Diary',
                                        style: TextStyle(
                                          fontFamily: 'Caveat',
                                          fontSize: 42,
                                          color: Color(0xffd9b17c),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: Transform.translate(
                                      offset: Offset(
                                        40 * (t * 8).clamp(0, 1),
                                        0,
                                      ),
                                      child: const Icon(
                                        Icons.lock_open,
                                        color: WitcherColors.goldBright,
                                        size: 40,
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            : null,
                      ),
                    ),
                  ),
                );
              },
            ),
          Positioned(
            right: 16,
            bottom: 18,
            child: FilledButton(
              onPressed: widget.done,
              child: const Text('Skip'),
            ),
          ),
        ],
      );
    },
  );
}
