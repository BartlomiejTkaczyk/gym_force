import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/sky_hooks.dart';

/// The faint field of tiny stars over the night card's sky: three layers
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
