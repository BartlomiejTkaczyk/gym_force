import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:health_force_mockup/features/sleep/presentation/tiles/night_tile/sky_hooks.dart';
import 'package:health_force_mockup/features/sleep/presentation/tiles/night_tile/sky_icons.dart';

/// The faint field of tiny stars over the whole evening card: three layers
/// that twinkle apart. The stars stand in the same places every time.
class StarField extends StatelessWidget {
  const StarField({super.key, required this.seconds});

  final ValueListenable<double> seconds;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: CustomPaint(painter: _StarFieldPainter(seconds)),
  );
}

/// Each layer: 13 stars at [x, y] in fractions of the card, with a radius.
final _fieldLayers = [
  for (var layer = 0; layer < 3; layer++) _fieldLayer(11 + layer * 97),
];

List<(double, double, double)> _fieldLayer(int seed) {
  var state = seed;
  double next() {
    state = state * 16807 % 2147483647;
    return state / 2147483647;
  }

  return [
    for (var i = 0; i < 13; i++) (next(), next(), 0.7 + next() * 0.6),
  ];
}

/// How each layer twinkles: its period and delay in seconds.
const _fieldPace = [(4.6, 0.0), (3.4, 1.3), (6.2, 2.9)];

class _StarFieldPainter extends CustomPainter {
  _StarFieldPainter(this.seconds) : super(repaint: seconds);

  final ValueListenable<double> seconds;

  @override
  void paint(Canvas canvas, Size size) {
    for (var layer = 0; layer < _fieldLayers.length; layer++) {
      final (period, delay) = _fieldPace[layer];
      final opacity = 0.25 + 0.75 * swing(seconds.value, period, delay: delay);
      final paint = Paint()
        ..color = Color.fromRGBO(255, 255, 255, 0.75 * opacity)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 0.35);
      for (final (x, y, r) in _fieldLayers[layer]) {
        canvas.drawCircle(Offset(x * size.width, y * size.height), r * 0.8, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_StarFieldPainter old) => old.seconds != seconds;
}

/// The stars around the evening's moon, each twinkling at its own pace.
class EveningStars extends StatelessWidget {
  const EveningStars({super.key, required this.seconds});

  final ValueListenable<double> seconds;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: CustomPaint(painter: _EveningStarsPainter(seconds)),
  );
}

/// [left, top, size, delay]: from 7 px up a four-pointed sparkle, smaller a
/// dot. Positions are from the top left of the sky.
const _eveningStars = [
  (56.0, 3.0, 12.0, 0.8),
  (5.0, 13.0, 8.0, 2.1),
  (100.0, -14.0, 2.5, 0.0),
  (34.0, 21.0, 2.0, 1.6),
  (76.0, 30.0, 2.5, 2.6),
  (142.0, -6.0, 1.5, 1.2),
  (196.0, -13.0, 2.0, 0.4),
  (238.0, 3.0, 2.5, 1.9),
  (251.0, 27.0, 1.5, 3.0),
  (306.0, 12.0, 2.0, 1.0),
  (226.0, -3.0, 8.0, 2.4),
];

class _EveningStarsPainter extends CustomPainter {
  _EveningStarsPainter(this.seconds) : super(repaint: seconds);

  final ValueListenable<double> seconds;

  static const _glow = MaskFilter.blur(BlurStyle.normal, 2);

  @override
  void paint(Canvas canvas, Size size) {
    for (final (left, top, starSize, delay) in _eveningStars) {
      final period = 2.8 + ((left * 7 + top * 3).abs() % 25) / 10;
      final t = seconds.value - delay;
      // Before its first twinkle a star stands half lit.
      var opacity = 0.55;
      var scale = 1.0;
      if (t >= 0) {
        final lit = (1 + math.cos(2 * math.pi * t / period)) / 2;
        opacity = 0.3 + 0.65 * lit;
        scale = 0.75 + 0.25 * lit;
      }
      final center = Offset(left + starSize / 2, top + starSize / 2);
      final drawn = starSize * scale;
      final white = Color.fromRGBO(255, 255, 255, opacity);
      if (starSize >= 7) {
        canvas
          ..drawCircle(
            center,
            drawn * 0.3,
            Paint()
              ..color = white.withValues(alpha: opacity * 0.6)
              ..maskFilter = _glow,
          )
          ..save()
          ..translate(center.dx - drawn / 2, center.dy - drawn / 2);
        SparklePainter(white).paint(canvas, Size.square(drawn));
        canvas.restore();
      } else {
        canvas
          ..drawCircle(
            center,
            drawn / 2 + 1,
            Paint()
              ..color = white.withValues(alpha: opacity * 0.5)
              ..maskFilter = _glow,
          )
          ..drawCircle(center, drawn / 2, Paint()..color = white);
      }
    }
  }

  @override
  bool shouldRepaint(_EveningStarsPainter old) => old.seconds != seconds;
}
