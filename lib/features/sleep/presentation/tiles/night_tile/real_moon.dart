import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';

/// The evening's moon, drawn to look like the real one: waxing gibbous, lit
/// from the right, with the seas where they lie on the near side, a few
/// bright young craters, rough ground along the terminator, a darker edge
/// and the night side faintly lit by the Earth.
class RealMoon extends StatelessWidget {
  const RealMoon({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: CustomPaint(size: Size.square(size), painter: const _MoonPainter()),
  );
}

/// The moon's radius in its 100 × 100 box.
const _radius = 47.0;

/// How much of the moon is lit.
const _lit = 0.8;

/// The seas, [x, y, rx, ry] in the moon's -1…1 box, a turn in degrees and
/// how dark: Procellarum, the way to Imbrium, Imbrium, Serenitatis,
/// Tranquillitatis, Vaporum, Cognitum, Nubium, Humorum, Crisium,
/// Fecunditatis, Nectaris, Frigoris.
const _seas = [
  (-0.56, 0.02, 0.28, 0.45, 10.0, 0.42),
  (-0.42, -0.2, 0.18, 0.15, 0.0, 0.42),
  (-0.24, -0.36, 0.3, 0.22, -15.0, 0.55),
  (0.17, -0.3, 0.15, 0.14, 0.0, 0.55),
  (0.3, -0.04, 0.2, 0.15, 20.0, 0.52),
  (-0.05, -0.12, 0.14, 0.08, 0.0, 0.36),
  (-0.3, 0.12, 0.12, 0.08, 0.0, 0.32),
  (-0.18, 0.36, 0.2, 0.13, -10.0, 0.4),
  (-0.45, 0.42, 0.09, 0.09, 0.0, 0.45),
  (0.66, -0.25, 0.11, 0.09, 0.0, 0.6),
  (0.5, 0.16, 0.12, 0.17, 10.0, 0.45),
  (0.3, 0.32, 0.09, 0.09, 0.0, 0.45),
  (-0.05, -0.66, 0.38, 0.06, -5.0, 0.35),
];

/// Bright young craters, [x, y, radius, glow]: Copernicus, Kepler,
/// Aristarchus, Tycho.
const _craters = [
  (-0.28, -0.06, 0.025, 0.25),
  (-0.5, -0.06, 0.018, 0.2),
  (-0.62, -0.3, 0.02, 0.3),
  (-0.12, 0.72, 0.03, 0.35),
];

class _MoonPainter extends CustomPainter {
  const _MoonPainter();

  @override
  void paint(Canvas canvas, Size size) {
    // Everything is computed in the 100-unit box and scaled by hand, so the
    // blurs scale with the moon.
    final k = size.width / 100;
    Offset at(double x, double y) => Offset(x * k, y * k);
    final center = at(50, 50);
    final radius = _radius * k;
    final box = Offset.zero & size;

    canvas
      ..save()
      ..clipPath(Path()..addOval(Rect.fromCircle(center: center, radius: radius)));

    // The face: brightest a little right of the middle, darker to the edge.
    canvas.drawRect(
      box,
      Paint()
        ..shader = ui.Gradient.radial(
          at(57, 45),
          60 * k,
          const [
            Color(0xFFF7F5EE),
            Color(0xFFE4E0D5),
            Color(0xFFC6C1B4),
            Color(0xFFAAA598),
          ],
          const [0, 0.6, 0.9, 1],
        ),
    );

    // The seas: soft-edged and ragged, each made of a few overlapping
    // ellipses that run into each other.
    final random = math.Random(4);
    for (final (x, y, rx, ry, turn, shade) in _seas) {
      final seaPaint = Paint()
        ..color = const Color(0xFF74716A).withValues(alpha: shade * 0.55)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 2.4 * k);
      for (var lump = 0; lump < 3; lump++) {
        final dx = (random.nextDouble() - 0.5) * rx * 0.5;
        final dy = (random.nextDouble() - 0.5) * ry * 0.5;
        final grow = 0.75 + random.nextDouble() * 0.35;
        final seaCenter = at(
          50 + (x + dx) * _radius,
          50 + (y + dy) * _radius,
        );
        canvas
          ..save()
          ..translate(seaCenter.dx, seaCenter.dy)
          ..rotate((turn + (random.nextDouble() - 0.5) * 30) * math.pi / 180)
          ..drawOval(
            Rect.fromCenter(
              center: Offset.zero,
              width: rx * _radius * 2 * grow * k,
              height: ry * _radius * 2 * grow * k,
            ),
            seaPaint,
          )
          ..restore();
      }
    }

    // The ground: fine bumps lit from the right, each a little darker on its
    // left and lighter on its right. They and the dimming under them are
    // strongest along the terminator, where the sun is low over the ground.
    canvas.drawRect(
      box,
      Paint()
        ..shader = ui.Gradient.linear(
          Offset.zero,
          Offset(size.width, 0),
          const [Color(0x38000000), Color(0x1A000000), Color(0x0F000000)],
          const [0.18, 0.55, 1],
        ),
    );
    final ground = math.Random(9);
    final dark = Paint();
    final light = Paint();
    for (var i = 0; i < 700; i++) {
      final x = 3 + ground.nextDouble() * 94;
      final y = 3 + ground.nextDouble() * 94;
      final low = _lowLight(x / 100);
      final r = (0.5 + ground.nextDouble() * 1.2) * k;
      final bump = at(x, y);
      dark.color = const Color(0xFF3A372F).withValues(alpha: 0.1 * low);
      light.color = const Color(0xFFFFFDF6).withValues(alpha: 0.08 * low);
      canvas
        ..drawCircle(bump.translate(-0.4 * r, 0), r, dark)
        ..drawCircle(bump.translate(0.4 * r, 0), r * 0.8, light);
    }

    // Bright young craters with a glow around them.
    for (final (x, y, r, glow) in _craters) {
      final crater = at(50 + x * _radius, 50 + y * _radius);
      canvas
        ..drawCircle(
          crater,
          r * _radius * 2.6 * k,
          Paint()
            ..color = const Color(0xFFFFFDF6).withValues(alpha: glow)
            ..maskFilter = MaskFilter.blur(BlurStyle.normal, 1.5 * k),
        )
        ..drawCircle(
          crater,
          r * _radius * k,
          Paint()..color = const Color(0x99FFFDF6),
        );
    }

    // The night side: left of the terminator, half an ellipse from the top of
    // the moon to its bottom, and on past the edge, so the blur leaves the
    // edge dark. First a wide dimming, then the shadow itself.
    final night = Path()
      ..moveTo(50 * k, (50 - _radius) * k)
      ..arcToPoint(
        at(50, 50 + _radius),
        radius: Radius.elliptical(_radius * (2 * _lit - 1) * k, _radius * k),
        clockwise: false,
      )
      ..lineTo(50 * k, 110 * k)
      ..lineTo(-10 * k, 110 * k)
      ..lineTo(-10 * k, -10 * k)
      ..lineTo(50 * k, -10 * k)
      ..close();
    canvas
      ..drawPath(
        night,
        Paint()
          ..color = const Color(0x660D1030)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, 6 * k),
      )
      ..drawPath(
        night,
        Paint()
          ..color = const Color(0xDB0C0F2E)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, 1.5 * k),
      )
      ..restore();
  }

  /// How strongly the ground shows at [x], 0…1 across the box: whole up to
  /// the terminator, about a third where the light is full.
  static double _lowLight(double x) => x <= 0.18
      ? 1
      : x <= 0.55
      ? ui.lerpDouble(1, 0.48, (x - 0.18) / 0.37)!
      : ui.lerpDouble(0.48, 0.29, (x - 0.55) / 0.45)!;

  @override
  bool shouldRepaint(_MoonPainter old) => false;
}
