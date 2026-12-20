import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/food/presentation/tiles/water_tile/water_colors.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/ui/svg_path.dart';
import 'package:material_ui/material_ui.dart';

/// One glass of the goal, as a button: a tap fills the glasses up to it.
///
/// [level] is how full it is, 0–1: the water rises to it, a little over the
/// line and back, with the waves sliding by, or sinks, after [delay].
/// [next] marks the next glass to fill: a dashed outline and a plus.
class WaterGlassButton extends HookWidget {
  const WaterGlassButton({
    super.key,
    required this.number,
    required this.level,
    required this.next,
    required this.delay,
    required this.onTap,
  });

  final int number;
  final double level;
  final bool next;
  final Duration delay;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final pressed = useState(false);
    // The level shown: follows [level] after [delay].
    final shown = useState(level);
    useEffect(() {
      if (shown.value == level) return null;
      var cancelled = false;
      Future.delayed(delay, () {
        if (!cancelled) shown.value = level;
      }).ignore();
      return () => cancelled = true;
    }, [level]);

    return Semantics(
      button: true,
      toggled: level >= 1,
      label: context.l10n.foodWaterGlass(number),
      // Leaving out what is below takes its tap away from screen readers too.
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => pressed.value = true,
        onTapUp: (_) => pressed.value = false,
        onTapCancel: () => pressed.value = false,
        onTap: onTap,
        child: AnimatedScale(
          scale: pressed.value ? 0.9 : 1,
          duration: const Duration(milliseconds: 150),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 4),
            child: AspectRatio(
              aspectRatio: _view.width / _view.height,
              child: TweenAnimationBuilder<double>(
                tween: Tween(
                  end: shown.value <= 0 ? _empty : (1 - shown.value) * _drop,
                ),
                duration: const Duration(milliseconds: 700),
                curve: const Cubic(0.34, 1.4, 0.64, 1),
                builder: (context, down, _) => TweenAnimationBuilder<double>(
                  tween: Tween(end: shown.value),
                  duration: const Duration(milliseconds: 1400),
                  curve: Curves.easeOut,
                  builder: (context, slide, _) => TweenAnimationBuilder<Color?>(
                    tween: ColorTween(
                      end: shown.value >= 1
                          ? WaterColors.deep
                          : next
                          ? WaterColors.water
                          : const Color(0x33292B26),
                    ),
                    duration: const Duration(milliseconds: 300),
                    builder: (context, outline, _) => CustomPaint(
                      painter: _GlassPainter(
                        down: down,
                        slide: slide,
                        outline: outline!,
                        next: next,
                      ),
                    ),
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

/// The part of the drawing shown: the glass with its outline.
const _view = Rect.fromLTWH(1.4, 1.4, 33.2, 49.2);

final _glass = svgPath(
  'M4.6 3 H31.4 Q33.2 3 33.08 4.8 L30.4 45 Q30.13 49 26.2 49 H9.8 '
  'Q5.87 49 5.6 45 L2.92 4.8 Q2.8 3 4.6 3 Z',
);

/// The inside: within the walls, above a thick base.
final _inside = svgPath(
  'M5.2 3 H30.8 L28.24 41.4 Q28.03 44.6 24.9 44.6 H11.1 Q7.97 44.6 7.76 '
  '41.4 Z',
);

/// The water of a full glass: a light wave behind and the water in front,
/// out of step. Both a wave (12) wider than the glass on each side, so they
/// can slide by one.
final _waveBack = svgPath(
  'M-12 9 Q-9 6.6 -6 9 T0 9 T6 9 T12 9 T18 9 T24 9 T30 9 T36 9 T42 9 '
  'T48 9 V46 H-12 Z',
);
final _waveFront = svgPath(
  'M-12 11 Q-9 13.4 -6 11 T0 11 T6 11 T12 11 T18 11 T24 11 T30 11 T36 11 '
  'T42 11 T48 11 V46 H-12 Z',
);

/// How far down the water sits in an empty glass: out of sight.
const _empty = 38.0;

/// How far down it sits in a glass only a sliver full.
const _drop = 32.0;

class _GlassPainter extends CustomPainter {
  const _GlassPainter({
    required this.down,
    required this.slide,
    required this.outline,
    required this.next,
  });

  /// How far down the water sits right now, overshooting a little on the
  /// way.
  final double down;

  /// How far the waves have slid, 0–1.
  final double slide;
  final Color outline;
  final bool next;

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..scale(size.width / _view.width, size.height / _view.height)
      ..translate(-_view.left, -_view.top);

    canvas.drawPath(_glass, Paint()..color = const Color(0xB3FFFFFF));

    canvas
      ..save()
      ..clipPath(_inside)
      ..translate(0, down);
    canvas.drawPath(
      _waveBack.shift(Offset(slide * 12, 0)),
      Paint()..color = WaterColors.light,
    );
    canvas.drawPath(
      _waveFront.shift(Offset(slide * -12, 0)),
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [WaterColors.top, WaterColors.water],
        ).createShader(const Rect.fromLTWH(0, 9, 36, 37)),
    );
    canvas.restore();

    // A streak of light down the glass.
    canvas.drawLine(
      const Offset(9.6, 8),
      const Offset(11.4, 38),
      Paint()
        ..color = const Color(0x8CFFFFFF)
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round,
    );

    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..color = outline
      ..strokeWidth = 1.5
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(next ? _dashed(_glass, 3, 2.6) : _glass, stroke);

    if (next) {
      final plus = Paint()
        ..style = PaintingStyle.stroke
        ..color = WaterColors.deep
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round;
      canvas
        ..drawLine(const Offset(18, 19.5), const Offset(18, 28.5), plus)
        ..drawLine(const Offset(13.5, 24), const Offset(22.5, 24), plus);
    }
  }

  /// [path] cut into dashes [on] long with gaps [off] long.
  static Path _dashed(Path path, double on, double off) {
    final dashed = Path();
    for (final metric in path.computeMetrics()) {
      for (var at = 0.0; at < metric.length; at += on + off) {
        dashed.addPath(metric.extractPath(at, at + on), Offset.zero);
      }
    }
    return dashed;
  }

  @override
  bool shouldRepaint(_GlassPainter oldDelegate) =>
      oldDelegate.down != down ||
      oldDelegate.slide != slide ||
      oldDelegate.outline != outline ||
      oldDelegate.next != next;
}
