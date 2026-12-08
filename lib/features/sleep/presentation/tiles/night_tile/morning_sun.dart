import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:health_force_mockup/features/sleep/presentation/tiles/night_tile/sky_parts.dart';

/// The morning's sun: a disc of light, no rays. While it is the "Wstaję"
/// button the word stands in its upper half, the half that is up, and a ring
/// of light runs out from it now and then.
///
/// [risen] goes from 0, half up over the card's edge, large and orange, to
/// 1, up in the sky, smaller and pale.
class MorningSun extends StatelessWidget {
  const MorningSun({
    super.key,
    required this.risen,
    required this.seconds,
    required this.flare,
    required this.onWake,
  });

  final double risen;
  final ValueListenable<double> seconds;

  /// The ring of light sent out once when the morning is marked here, 0…1;
  /// null when it is not playing.
  final double? flare;

  /// Null once the sun has risen: it is no longer a button.
  final VoidCallback? onWake;

  @override
  Widget build(BuildContext context) {
    final low = 1 - risen;
    return Semantics(
      button: onWake != null,
      label: onWake != null ? 'Wstaję' : null,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onWake,
        child: SizedBox.square(
          dimension: 120,
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              if (onWake != null)
                AnimatedBuilder(
                  animation: seconds,
                  builder: (context, _) => _pulse(seconds.value),
                ),
              if (flare case final flare?)
                Opacity(
                  opacity: 0.9 * (1 - flare),
                  child: Transform.scale(scale: 1 + 1.5 * flare, child: const _SunRing()),
                ),
              ColorFiltered(
                colorFilter: ColorFilter.matrix(_horizonFilter(low)),
                child: Container(
                  width: 100,
                  height: 100,
                  alignment: Alignment.topCenter,
                  padding: const EdgeInsets.only(top: 15),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      // The disc is cut before the last colour: its edge is
                      // golden, not orange.
                      radius: cornerRadius,
                      colors: [
                        Color(0xFFFFFEF4),
                        Color(0xFFFFF4C6),
                        Color(0xFFFFDD88),
                        Color(0xFFFFC762),
                      ],
                      stops: [0, 0.4, 0.76, 1],
                    ),
                    // Painted in order, so the pale ring comes last, over
                    // the glow.
                    boxShadow: [
                      BoxShadow(color: Color(0x66FFC06E), blurRadius: 66, spreadRadius: 18),
                      BoxShadow(color: Color(0xD9FFD87C), blurRadius: 30, spreadRadius: 8),
                      BoxShadow(color: Color(0x80FFF4CC), spreadRadius: 6),
                    ],
                  ),
                  child: AnimatedOpacity(
                    opacity: onWake != null ? 1 : 0,
                    duration: const Duration(milliseconds: 300),
                    child: const Text(
                      'Wstaję',
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.25,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF5F3408),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// The ring that runs out from the waiting sun every 3.4 s.
  Widget _pulse(double seconds) {
    final t = seconds - 1.4;
    if (t < 0) return const SizedBox.shrink();
    final phase = (t % 3.4) / 3.4 / 0.7;
    if (phase >= 1) return const SizedBox.shrink();
    final grown = const Cubic(0.2, 0.6, 0.3, 1).transform(phase);
    return Opacity(
      opacity: 0.8 * (1 - grown),
      child: Transform.scale(scale: 1 + 0.62 * grown, child: const _SunRing()),
    );
  }
}

class _SunRing extends StatelessWidget {
  const _SunRing();

  @override
  Widget build(BuildContext context) => Container(
    width: 100,
    height: 100,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: const Color(0xE6FFF8DE), width: 2),
    ),
  );
}

/// The colour change of the sun low on the horizon: more saturated, turned
/// towards orange and a little darker, by [amount] (0…1).
List<double> _horizonFilter(double amount) {
  List<double> multiply(List<double> a, List<double> b) => [
    for (var row = 0; row < 3; row++)
      for (var column = 0; column < 3; column++)
        a[row * 3] * b[column] +
            a[row * 3 + 1] * b[3 + column] +
            a[row * 3 + 2] * b[6 + column],
  ];

  const s = 1.3;
  final saturate = [
    0.213 + 0.787 * s, 0.715 - 0.715 * s, 0.072 - 0.072 * s, //
    0.213 - 0.213 * s, 0.715 + 0.285 * s, 0.072 - 0.072 * s, //
    0.213 - 0.213 * s, 0.715 - 0.715 * s, 0.072 + 0.928 * s, //
  ];
  const angle = -14 * math.pi / 180;
  final c = math.cos(angle);
  final n = math.sin(angle);
  final hue = [
    0.213 + c * 0.787 - n * 0.213, 0.715 - c * 0.715 - n * 0.715, 0.072 - c * 0.072 + n * 0.928, //
    0.213 - c * 0.213 + n * 0.143, 0.715 + c * 0.285 + n * 0.140, 0.072 - c * 0.072 - n * 0.283, //
    0.213 - c * 0.213 - n * 0.787, 0.715 - c * 0.715 + n * 0.715, 0.072 + c * 0.928 + n * 0.072, //
  ];
  final filter = multiply(hue, saturate).map((value) => value * 0.97).toList();
  const identity = [1.0, 0, 0, 0, 1.0, 0, 0, 0, 1.0];
  double at(int row, int column) =>
      ui.lerpDouble(identity[row * 3 + column], filter[row * 3 + column], amount)!;
  return [
    at(0, 0), at(0, 1), at(0, 2), 0, 0, //
    at(1, 0), at(1, 1), at(1, 2), 0, 0, //
    at(2, 0), at(2, 1), at(2, 2), 0, 0, //
    0, 0, 0, 1, 0, //
  ];
}

/// The sun's warm light around it, 230 px wide.
class SunHalo extends StatelessWidget {
  const SunHalo({super.key});

  @override
  Widget build(BuildContext context) => const SizedBox.square(
    dimension: 230,
    child: DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          radius: cornerRadius,
          colors: [Color(0xF2FFF6CE), Color(0x8CFFE2A0), Color(0x00FFD090)],
          stops: [0, 0.3, 0.7],
        ),
      ),
    ),
  );
}

/// The sun's beams, 520 px wide, slowly turning: one turn in three minutes.
class SunBeams extends StatelessWidget {
  const SunBeams({super.key, required this.seconds});

  final ValueListenable<double> seconds;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: const Size.square(520),
    painter: _BeamsPainter(seconds),
  );
}

/// The beams, [degrees, alpha], going round from the top.
const _beams = [
  (0.0, 0.0), (6.0, 0.6), (13.0, 0.0), (34.0, 0.0), (39.0, 0.38), (44.0, 0.0),
  (68.0, 0.0), (76.0, 0.55), (86.0, 0.0), (112.0, 0.0), (116.0, 0.34),
  (121.0, 0.0), (146.0, 0.0), (153.0, 0.55), (161.0, 0.0), (186.0, 0.0),
  (191.0, 0.38), (197.0, 0.0), (222.0, 0.0), (230.0, 0.6), (239.0, 0.0),
  (262.0, 0.0), (267.0, 0.34), (272.0, 0.0), (296.0, 0.0), (304.0, 0.55),
  (313.0, 0.0), (336.0, 0.0), (341.0, 0.38), (347.0, 0.0), (360.0, 0.0),
];

class _BeamsPainter extends CustomPainter {
  _BeamsPainter(this.seconds) : super(repaint: seconds);

  final ValueListenable<double> seconds;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final rect = Offset.zero & size;
    final turn = (8 + seconds.value / 180 * 360) * math.pi / 180;
    canvas
      ..saveLayer(rect, Paint())
      ..drawCircle(
        center,
        size.width / 2,
        Paint()
          ..shader = SweepGradient(
            transform: GradientRotation(-math.pi / 2 + turn),
            colors: [
              for (final (_, alpha) in _beams)
                Color.fromRGBO(255, 250, 228, alpha),
            ],
            stops: [for (final (degrees, _) in _beams) degrees / 360],
          ).createShader(rect),
      )
      // Only a ring of them shows: none near the sun, fading far from it.
      ..drawCircle(
        center,
        size.width / 2,
        Paint()
          ..blendMode = BlendMode.dstIn
          ..shader = ui.Gradient.radial(
            center,
            256,
            const [Color(0x00000000), Color(0x00000000), Color(0xFF000000), Color(0x00000000)],
            const [0, 40 / 256, 84 / 256, 1],
          ),
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_BeamsPainter old) => old.seconds != seconds;
}
