import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../../core/audio/witcher_audio.dart';

class WitcherPageFlipTransition extends StatefulWidget {
  final int currentIndex;
  final Widget child;
  const WitcherPageFlipTransition({
    super.key,
    required this.currentIndex,
    required this.child,
  });
  @override
  State<WitcherPageFlipTransition> createState() => _TurnState();
}

class _TurnState extends State<WitcherPageFlipTransition>
    with SingleTickerProviderStateMixin {
  late final AnimationController motion;
  GlobalKey current = GlobalKey();
  GlobalKey? prior;
  Widget? outgoing;
  ui.Image? before, after;
  bool forward = true;

  @override
  void initState() {
    super.initState();
    motion =
        AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 1080),
        )..addStatusListener((status) {
          if (status == AnimationStatus.completed) setState(_clear);
        });
  }

  void _clear() {
    before?.dispose();
    after?.dispose();
    before = after = null;
    prior = null;
    outgoing = null;
  }

  @override
  void didUpdateWidget(WitcherPageFlipTransition old) {
    super.didUpdateWidget(old);
    if (old.currentIndex == widget.currentIndex) return;
    motion.stop();
    _clear();
    forward = widget.currentIndex > old.currentIndex;
    outgoing = old.child;
    prior = current;
    current = GlobalKey();
    final target = current;
    // Lay both spreads out once. Capture the scrolled leaves, not a blank overlay.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || target != current) return;
      final ratio = MediaQuery.devicePixelRatioOf(context).clamp(1.0, 1.5);
      ui.Image capture(GlobalKey key) =>
          (key.currentContext!.findRenderObject() as RenderRepaintBoundary)
              .toImageSync(pixelRatio: ratio);
      try {
        before = capture(prior!);
        after = capture(current);
      } catch (_) {
        // A renderer without snapshot support can still change chapters.
        setState(_clear);
        return;
      }
      setState(() {
        outgoing = null;
        prior = null;
      });
      WitcherAudio.pageFlip();
      motion.duration = Duration(
        milliseconds: (current.currentContext!.size?.width ?? 0) > 900
            ? 1080
            : 760,
      );
      motion.forward(from: 0);
    });
  }

  @override
  void dispose() {
    motion.dispose();
    _clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AbsorbPointer(
    absorbing: before != null || outgoing != null,
    child: Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(key: current, child: widget.child),
        if (outgoing != null) RepaintBoundary(key: prior, child: outgoing),
        if (before != null)
          RepaintBoundary(
            child: CustomPaint(
              painter: _Paper(motion, before!, after!, forward),
            ),
          ),
      ],
    ),
  );
}

class _Paper extends CustomPainter {
  final Animation<double> time;
  final ui.Image before, after;
  final bool forward;
  _Paper(this.time, this.before, this.after, this.forward)
    : super(repaint: time);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final spread = w > 900;
    final reverseSingle = !spread && !forward;
    final t = Curves.easeInOutSine.transform(
      reverseSingle ? 1 - time.value : time.value,
    );
    final dir = forward || !spread ? 1.0 : -1.0;
    final spine = spread ? w / 2 : 0.0;
    final start = spread ? w * .011 : 0.0;
    final length = w * (spread ? .411 : .925);
    final top = h * .048, bottom = h * .937;
    final front = reverseSingle ? after : before;
    final back = reverseSingle ? before : after;
    final bounds = Offset.zero & size;
    final scaleX = front.width / w, scaleY = front.height / h;
    void flat(ui.Image image, Rect rect) {
      canvas.drawImageRect(
        image,
        Rect.fromLTRB(
          rect.left * scaleX,
          rect.top * scaleY,
          rect.right * scaleX,
          rect.bottom * scaleY,
        ),
        rect,
        Paint(),
      );
    }

    if (reverseSingle) flat(before, bounds);
    if (spread) flat(before, Rect.fromLTWH(dir > 0 ? 0 : spine, 0, spine, h));
    canvas.save();
    canvas.clipRect(bounds);
    const cols = 56, rows = 18;
    final points = <Offset>[], uv = <Offset>[], colors = <Color>[];
    final fronts = <int>[], backs = <int>[];
    final lift = math.sin(math.pi * t);
    // A single leaf exits through the left edge at a quarter revolution.
    final angle = math.pi * t * (spread ? 1 : .53);
    // Integrate a bending sheet from the sewn edge. The lower corner leads,
    // then the rest of the leaf catches up and settles against the book.
    for (int j = 0; j <= rows; j++) {
      final v = j / rows;
      double x = start, z = 0;
      for (int i = 0; i <= cols; i++) {
        final u = i / cols;
        final theta =
            angle +
            lift * (.64 * (u - .5) + .44 * (v - .5) * u + .36 * v * v * u * u);
        if (i > 0) {
          x += length / cols * math.cos(theta);
          z += length / cols * math.sin(theta);
        }
        final perspective = 1 + z / w * .12;
        points.add(
          Offset(
            spine + dir * x * perspective,
            top + (bottom - top) * v + (v - .5) * z * .085 - z * .036 * v * v,
          ),
        );
        uv.add(
          Offset(
            (spine + dir * (start + u * length)) * scaleX,
            (top + (bottom - top) * v) * scaleY,
          ),
        );
        final light =
            (255 -
                    lift *
                        (28 +
                            48 * math.cos(u * math.pi + angle).abs() +
                            35 * (1 - u)))
                .round();
        colors.add(Color.fromARGB(255, light, light, light));
        if (i > 0 && j > 0) {
          final k = points.length - 1, a = k - cols - 2;
          final visibleFront = (points[k].dx - points[k - 1].dx) * dir >= 0;
          (visibleFront ? fronts : backs).addAll([a, a + 1, k, a, k, k - 1]);
        }
      }
    }
    final silhouette = Path()..moveTo(spine + dir * start, top);
    for (int j = 0; j <= rows; j++) {
      final edge = points[j * (cols + 1) + cols];
      silhouette.lineTo(edge.dx, edge.dy);
    }
    silhouette
      ..lineTo(spine + dir * start, bottom)
      ..close();
    canvas.drawPath(
      silhouette.shift(Offset(dir * lift * 14, 9 * lift)),
      Paint()
        ..color = Colors.black.withValues(alpha: .43 * lift)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 1 + lift * 17),
    );
    void face(ui.Image image, List<int> indices, List<Offset> coords) {
      if (indices.isEmpty) return;
      final mesh = ui.Vertices(
        ui.VertexMode.triangles,
        points,
        textureCoordinates: coords,
        colors: colors,
        indices: indices,
      );
      final shader = ui.ImageShader(
        image,
        TileMode.clamp,
        TileMode.clamp,
        Matrix4.identity().storage,
        filterQuality: FilterQuality.medium,
      );
      canvas.drawVertices(mesh, BlendMode.modulate, Paint()..shader = shader);
      mesh.dispose();
      shader.dispose();
    }

    face(front, fronts, uv);
    if (spread) {
      face(back, backs, [for (final p in uv) Offset(back.width - p.dx, p.dy)]);
    }
    final rim = Path()..moveTo(points[cols].dx, points[cols].dy);
    for (int j = 1; j <= rows; j++) {
      final edge = points[j * (cols + 1) + cols];
      rim.lineTo(edge.dx, edge.dy);
    }
    canvas.drawPath(
      rim,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..color = const Color(0xffffdf9d).withValues(alpha: lift),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_Paper old) => old.before != before || old.after != after;
}
