import 'dart:math' as math;

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/food/presentation/tiles/nutrition_tile/arc_drag.dart';
import 'package:gym_force/features/food/presentation/tiles/nutrition_tile/slider_knob.dart';
import 'package:gym_force/features/food/presentation/tiles/nutrition_tile/use_glide.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/ui/formatters/number_format.dart';
import 'package:material_ui/material_ui.dart';

/// A gauge on a half circle filled from its left end, with a dot at the tip
/// to drag along it (or the arc tapped anywhere) from 0 to [max], one by
/// one. [child] sits inside, at the bottom between the ends.
class HalfCircleGauge extends HookWidget {
  const HalfCircleGauge({
    super.key,
    required this.label,
    required this.value,
    required this.max,
    required this.unit,
    required this.color,
    required this.track,
    required this.onChanged,
    required this.onChangeEnd,
    required this.child,
  });

  final String label;
  final int value;
  final int max;
  final String unit;
  final Color color;
  final Color track;

  /// Called with the value while the dot is dragged.
  final ValueChanged<int> onChanged;

  /// Called with the value to keep: when the dot is let go, the arc is
  /// tapped or a screen reader steps the value.
  final ValueChanged<int> onChangeEnd;
  final Widget child;

  static const _width = 84.0;
  static const _stroke = 8.0;
  static const _radius = (_width - _stroke) / 2;
  static const _centerY = _stroke / 2 + _radius;
  static const _center = Offset(_width / 2, _centerY);
  static const _height = _centerY + _stroke / 2;
  static const _dot = 16.0;

  @override
  Widget build(BuildContext context) {
    final dragging = useState(false);
    final target = max > 0 ? (value / max).clamp(0.0, 1.0) : 0.0;
    final share = useGlide(target, instant: dragging.value);

    // Where the dot was last dragged to; kept when it is let go.
    final dragged = useRef(value);

    int valueAtPoint(Offset point) =>
        valueAt(halfCircleShareAt(point, _center), max, 1);

    void dragTo(Offset point) {
      dragged.value = valueAtPoint(point);
      onChanged(dragged.value);
    }

    // A pan that never started is cancelled too (a tap); nothing to keep.
    void endDrag() {
      if (!dragging.value) return;
      dragging.value = false;
      onChangeEnd(dragged.value);
    }

    final knob =
        _center +
        Offset(
          -math.cos(share * math.pi) * _radius,
          -math.sin(share * math.pi) * _radius,
        );

    return Semantics(
      slider: true,
      label: label,
      value: '${formatWhole(value, context.l10n.localeName)} $unit',
      increasedValue: '${math.min(max, value + 1)} $unit',
      decreasedValue: '${math.max(0, value - 1)} $unit',
      onIncrease: () => onChangeEnd(math.min(max, value + 1)),
      onDecrease: () => onChangeEnd(math.max(0, value - 1)),
      child: SizedBox(
        width: _width,
        height: _height,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            CustomPaint(
              size: const Size(_width, _height),
              painter: _GaugePainter(share: share, color: color, track: track),
            ),
            Positioned.fill(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: ExcludeSemantics(child: child),
              ),
            ),
            // Where a finger grabs the slider: the arc and a bit around it.
            GestureDetector(
              onTapUp: (details) =>
                  onChangeEnd(valueAtPoint(details.localPosition)),
              onPanStart: (details) {
                dragging.value = true;
                dragTo(details.localPosition);
              },
              onPanUpdate: (details) => dragTo(details.localPosition),
              onPanEnd: (_) => endDrag(),
              onPanCancel: endDrag,
              child: CustomPaint(
                size: const Size(_width, _height),
                painter: const _ArcHitArea(),
              ),
            ),
            Positioned(
              left: knob.dx - _dot / 2,
              top: knob.dy - _dot / 2,
              child: IgnorePointer(
                child: SliderKnob(
                  size: _dot,
                  border: 2.5,
                  color: color,
                  dragging: dragging.value,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

const _arcRect = Rect.fromLTWH(
  HalfCircleGauge._width / 2 - HalfCircleGauge._radius,
  HalfCircleGauge._centerY - HalfCircleGauge._radius,
  HalfCircleGauge._radius * 2,
  HalfCircleGauge._radius * 2,
);

class _GaugePainter extends CustomPainter {
  const _GaugePainter({
    required this.share,
    required this.color,
    required this.track,
  });

  final double share;
  final Color color;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = HalfCircleGauge._stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(_arcRect, math.pi, math.pi, false, paint..color = track);
    if (share > 0) {
      canvas.drawArc(
        _arcRect,
        math.pi,
        share * math.pi,
        false,
        paint..color = color,
      );
    }
  }

  @override
  bool shouldRepaint(_GaugePainter oldDelegate) =>
      oldDelegate.share != share ||
      oldDelegate.color != color ||
      oldDelegate.track != track;
}

/// Takes touches only on the arc and a bit around it.
class _ArcHitArea extends CustomPainter {
  const _ArcHitArea();

  @override
  void paint(Canvas canvas, Size size) {}

  @override
  bool? hitTest(Offset position) {
    final fromCenter = position - HalfCircleGauge._center;
    return fromCenter.dy <= HalfCircleGauge._stroke &&
        (fromCenter.distance - HalfCircleGauge._radius).abs() <=
            (HalfCircleGauge._stroke + 20) / 2;
  }

  @override
  bool shouldRepaint(_ArcHitArea oldDelegate) => false;
}
