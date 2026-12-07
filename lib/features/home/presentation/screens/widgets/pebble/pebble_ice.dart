import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:health_force_mockup/features/home/presentation/screens/widgets/pebble/pebble_look.dart';
import 'package:health_force_mockup/features/home/presentation/screens/widgets/pebble/pebble_motion.dart';
import 'package:health_force_mockup/shared/day_areas/day_area.dart';

/// How far the ice reaches beyond the stone on every side, as a fraction of
/// the stone's width.
const pebbleIceOverhang = 0.11;

/// Width of the ice for which the lengths in this file were chosen: a stone
/// of 62 pixels and the overhang on both sides.
const _designWidth = 62 * (1 + 2 * pebbleIceOverhang);

/// The ice settles onto the stone from a little bigger, then the frost
/// creeps in.
const _formingDuration = Duration(milliseconds: 900);
const _settling = Interval(0, 5 / 9, curve: Cubic(0.32, 0.72, 0, 1));
const _frosting = Interval(1 / 9, 1, curve: Curves.easeOut);

/// The ice over the Pebble of a day that is over.
///
/// A shell in the shape of the stone. It is clear in the middle, so the stone
/// keeps the colour of how the day ended. The ice shows at the edge: a rim of
/// light, a cold tint, frost and a fine crack.
///
/// Fills its parent, which should be bigger than the stone by
/// [pebbleIceOverhang] on every side.
class PebbleIce extends HookWidget {
  const PebbleIce({super.key, required this.glowing, required this.seed});

  /// Whether the ice glows green: the day went well for the Area.
  final bool glowing;

  /// From 0 to 1. Turns the frost and the crack differently on every Pebble.
  final double seed;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    final forming = useAnimationController(duration: _formingDuration);
    useEffect(() {
      if (still) {
        forming.value = 1;
      } else {
        forming.forward();
      }
      return null;
    }, [forming, still]);

    return AnimatedBuilder(
      animation: forming,
      builder: (context, _) {
        final settled = _settling.transform(forming.value);
        return Opacity(
          opacity: settled,
          child: Transform.scale(
            scale: ui.lerpDouble(1.15, 1, settled),
            child: CustomPaint(
              painter: _IcePainter(
                glowing: glowing,
                seed: seed,
                frost: _frosting.transform(forming.value),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _IcePainter extends CustomPainter {
  const _IcePainter({
    required this.glowing,
    required this.seed,
    required this.frost,
  });

  final bool glowing;
  final double seed;

  /// How much of the frost has formed, from 0 to 1.
  final double frost;

  @override
  void paint(Canvas canvas, Size size) {
    final box = Offset.zero & size;
    final shell = _shellOf(box);
    // One pixel of the size the lengths were chosen for.
    final pixel = size.width / _designWidth;

    _paintGlow(canvas, shell, pixel);

    canvas.save();
    canvas.clipRRect(shell);
    _paintBody(canvas, shell, pixel);
    _paintFrost(canvas, box);
    _paintGlint(canvas, box, pixel);
    canvas.restore();
  }

  /// The shadow under the ice, or the green glow around it.
  void _paintGlow(Canvas canvas, RRect shell, double pixel) {
    final outside = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(shell.outerRect.inflate(40 * pixel))
      ..addRRect(shell);
    canvas.save();
    canvas.clipPath(outside);
    if (glowing) {
      final green = PebbleLook.of(DayAreaStatus.done).shade;
      canvas.drawRRect(
        shell.inflate(6 * pixel),
        Paint()
          ..color = green.withValues(alpha: 0.45)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, 10 * pixel),
      );
      canvas.drawRRect(
        shell.inflate(2 * pixel),
        Paint()
          ..color = green.withValues(alpha: 0.9)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, 4 * pixel),
      );
    } else {
      canvas.drawRRect(
        shell.deflate(2 * pixel).shift(Offset(0, 3 * pixel)),
        Paint()
          ..color = const Color(0x38386898)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, 4 * pixel),
      );
    }
    canvas.restore();
  }

  /// The ice itself: clear in the middle, cold and lit at the edge.
  void _paintBody(Canvas canvas, RRect shell, double pixel) {
    final box = shell.outerRect;

    // A cold tint towards the edge.
    canvas.drawRect(
      box,
      Paint()
        ..shader = ui.Gradient.radial(
          box.center,
          box.shortestSide / 2,
          const [Color(0x00D6ECFC), Color(0x8CC4E2F8)],
          const [0.74, 1],
        ),
    );

    // A wide, soft light on the upper left.
    canvas.save();
    canvas.translate(box.width * 0.28, box.height * 0.14);
    canvas.scale(box.width * 0.9, box.height * 0.6);
    canvas.drawCircle(
      Offset.zero,
      0.6,
      Paint()
        ..shader = ui.Gradient.radial(Offset.zero, 0.6, const [
          Color(0x66FFFFFF),
          Color(0x00FFFFFF),
        ]),
    );
    canvas.restore();

    // Light inside the upper left edge, shadow inside the lower right one.
    _paintInnerShadow(
      canvas,
      shell,
      offset: Offset(pixel, 2 * pixel),
      blur: pixel,
      color: const Color(0x99FFFFFF),
    );
    _paintInnerShadow(
      canvas,
      shell,
      offset: Offset(-2 * pixel, -3 * pixel),
      blur: 2.5 * pixel,
      color: const Color(0x38689CCC),
    );

    // A thin rim of light all the way around.
    canvas.drawRRect(
      shell.deflate(pixel / 2),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = pixel
        ..color = const Color(0xBFFFFFFF),
    );
  }

  /// A shadow that [shell] casts on its own inside when lit from [offset].
  void _paintInnerShadow(
    Canvas canvas,
    RRect shell, {
    required Offset offset,
    required double blur,
    required Color color,
  }) {
    final around = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(shell.outerRect.inflate(4 * blur + offset.distance))
      ..addRRect(shell.shift(offset));
    canvas.drawPath(
      around,
      Paint()
        ..color = color
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, blur),
    );
  }

  /// White specks towards the edge and a fine crack with its shadow.
  void _paintFrost(Canvas canvas, Rect box) {
    if (frost <= 0) return;

    // Drawn in a box 100 units wide, a little bigger than the ice and turned
    // by the seed.
    canvas.save();
    canvas.translate(box.center.dx, box.center.dy);
    canvas.rotate(seed * 2 * math.pi);
    canvas.scale(1.15 * box.width / 100);
    canvas.translate(-50, -50);

    final random = math.Random((seed * 1000000).round());
    final speck = Paint();
    for (var i = 0; i < 600; i++) {
      final angle = random.nextDouble() * 2 * math.pi;
      // Only towards the edge, and denser there.
      final reach = 30 + 16 * math.sqrt(random.nextDouble());
      speck.color = Color.fromRGBO(
        255,
        255,
        255,
        0.8 * frost * (0.2 + 0.4 * random.nextDouble()),
      );
      canvas.drawCircle(
        Offset(50 + reach * math.cos(angle), 50 + reach * math.sin(angle)),
        0.3 + 0.5 * random.nextDouble(),
        speck,
      );
    }

    final crack = Path()
      ..moveTo(6, 68)
      ..lineTo(22, 62)
      ..lineTo(29, 66)
      ..lineTo(41, 57)
      ..moveTo(22, 62)
      ..lineTo(26, 51)
      ..moveTo(29, 66)
      ..lineTo(32, 77);
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(
      crack.shift(const Offset(0.8, 0.8)),
      line
        ..strokeWidth = 1.1
        ..color = Color.fromRGBO(71, 122, 166, 0.8 * frost * 0.3),
    );
    canvas.drawPath(
      crack,
      line
        ..strokeWidth = 0.9
        ..color = Color.fromRGBO(255, 255, 255, 0.8 * frost * 0.85),
    );

    canvas.restore();
  }

  /// A small dot of light and a thin arc of light along the upper left edge.
  void _paintGlint(Canvas canvas, Rect box, double pixel) {
    canvas.drawCircle(
      Offset(box.width * 0.285, box.height * 0.265),
      box.width * 0.035,
      Paint()
        ..color = const Color(0xE6FFFFFF)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 0.5 * pixel),
    );

    // The arc spans a quarter of a circle and fades out at both ends.
    const sweep = math.pi / 2;
    canvas.save();
    canvas.translate(box.center.dx, box.center.dy);
    canvas.rotate(-175 * math.pi / 180);
    canvas.drawArc(
      Rect.fromCircle(center: Offset.zero, radius: box.width * 0.41 - pixel),
      0,
      sweep,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2 * pixel
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 0.4 * pixel)
        ..shader = ui.Gradient.sweep(
          Offset.zero,
          const [
            Color(0x00FFFFFF),
            Color(0xF2FFFFFF),
            Color(0xF2FFFFFF),
            Color(0x00FFFFFF),
          ],
          const [0, 0.35, 0.65, 1],
          TileMode.clamp,
          0,
          sweep,
        ),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_IcePainter oldDelegate) =>
      glowing != oldDelegate.glowing ||
      seed != oldDelegate.seed ||
      frost != oldDelegate.frost;
}

/// The outline of the ice in [box]: the shape of the smooth stone.
RRect _shellOf(Rect box) {
  final [a, b, c, d] = pebbleShape;
  final w = box.width / 100;
  final h = box.height / 100;
  return RRect.fromRectAndCorners(
    box,
    topLeft: Radius.elliptical(a * w, c * h),
    topRight: Radius.elliptical((100 - a) * w, d * h),
    bottomRight: Radius.elliptical(b * w, (100 - d) * h),
    bottomLeft: Radius.elliptical((100 - b) * w, (100 - c) * h),
  );
}
