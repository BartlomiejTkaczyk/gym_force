import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// The orbit around the evening's moon once the night has started: the time
/// before falling asleep as a path of fifty dots. Where the time has passed
/// ([passed], 0…1, from the top and clockwise) a trail of light brightens
/// towards its head, a small light itself. Once the time is over the orbit
/// is one even ring and the light is gone.
///
/// The orbit is 112 px wide, 12 px off the edge of a 76 px moon.
class MoonOrbit extends StatelessWidget {
  const MoonOrbit({super.key, required this.passed});

  final double passed;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    // From second to second the trail moves on smoothly.
    tween: Tween(end: passed),
    duration: const Duration(seconds: 1),
    builder: (context, passed, _) => CustomPaint(
      size: const Size.square(112),
      painter: _OrbitPainter(passed.clamp(0, 1)),
    ),
  );
}

class _OrbitPainter extends CustomPainter {
  const _OrbitPainter(this.passed);

  final double passed;

  static const _radius = 50.0;
  static const _trail = Color(0xFFEEF1FF);

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final whole = passed >= 1;
    Offset onOrbit(double turn, double radius) => Offset(
      center.dx + radius * math.sin(turn * 2 * math.pi),
      center.dy - radius * math.cos(turn * 2 * math.pi),
    );

    // The dots give way to the trail: whole where it starts, gone at its
    // head, as they are ahead of it.
    for (var i = 0; i < 50; i++) {
      final turn = i / 50;
      final shown = whole
          ? 0.0
          : turn >= passed
          ? 1.0
          : 1 - turn / passed;
      if (shown <= 0) continue;
      canvas.drawCircle(
        onOrbit(turn, _radius),
        0.65,
        Paint()..color = Color.fromRGBO(255, 255, 255, 0.36 * shown),
      );
    }

    if (passed <= 0) return;
    final arc = Rect.fromCircle(center: center, radius: _radius);
    final sweep = 2 * math.pi * passed;
    // From nearly nothing at the start to full light at the head; once
    // whole, one even ring.
    final shader = SweepGradient(
      transform: const GradientRotation(-math.pi / 2),
      colors: [_trail.withValues(alpha: whole ? 0.72 : 0.06), _trail.withValues(alpha: whole ? 0.72 : 1)],
      stops: [0, whole ? 1 : passed],
    ).createShader(arc);
    canvas
      ..drawArc(
        arc,
        -math.pi / 2,
        sweep,
        false,
        Paint()
          ..shader = shader
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.5),
      )
      ..drawArc(
        arc,
        -math.pi / 2,
        sweep,
        false,
        Paint()
          ..shader = shader
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );

    if (whole) return;
    final head = onOrbit(passed, _radius);
    canvas
      ..drawCircle(
        head,
        4.5,
        Paint()
          ..color = const Color(0xE6E0E6FF)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
      )
      ..drawCircle(head, 2.6, Paint()..color = const Color(0xFFFFFFFF));
  }

  @override
  bool shouldRepaint(_OrbitPainter old) => old.passed != passed;
}
