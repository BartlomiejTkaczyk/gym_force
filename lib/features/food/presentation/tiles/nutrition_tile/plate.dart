import 'dart:math' as math;

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/food/presentation/tiles/nutrition_tile/arc_drag.dart';
import 'package:gym_force/features/food/presentation/tiles/nutrition_tile/nutrition_colors.dart';
import 'package:gym_force/features/food/presentation/tiles/nutrition_tile/slider_knob.dart';
import 'package:gym_force/features/food/presentation/tiles/nutrition_tile/use_glide.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// The plate seen from above. Around its rim an orange ring for the
/// calories, clockwise from the left side, with a dot at its tip to drag (or
/// the rim tapped anywhere); in the well a portion of each macro growing
/// towards the dashed outline of its goal.
class Plate extends HookWidget {
  const Plate({
    super.key,
    required this.caloriesEaten,
    required this.caloriesGoal,
    required this.macroShares,
    required this.onCaloriesChanged,
    required this.onCaloriesChangeEnd,
  });

  final int caloriesEaten;
  final int caloriesGoal;

  /// How much of each macro's goal is eaten; may go past 1.
  final Map<Macro, double> macroShares;

  /// Called with the calories while the dot is dragged.
  final ValueChanged<int> onCaloriesChanged;

  /// Called with the calories to keep: when the dot is let go, the rim is
  /// tapped or a screen reader steps the value.
  final ValueChanged<int> onCaloriesChangeEnd;

  static const size = Size(280, 282);
  static const center = Offset(140, 136);
  static const plateRadius = 132.0;
  static const wellRadius = 104.0;
  static const ringRadius = 118.0;
  static const ringWidth = 13.0;

  /// Where the ring starts: degrees clockwise from the top (the left side).
  static const ringStart = 270.0;

  /// The calories go in tens.
  static const _step = 10;

  @override
  Widget build(BuildContext context) {
    final dragging = useState(false);
    final target = caloriesGoal > 0
        ? (caloriesEaten / caloriesGoal).clamp(0.0, 1.0)
        : 0.0;
    final share = useGlide(target, instant: dragging.value);
    final portions = {
      for (final macro in Macro.values)
        macro: _usePortion(macroShares[macro] ?? 0),
    };

    // Where the dot was last dragged to; kept when it is let go.
    final dragged = useRef(caloriesEaten);

    int valueAtPoint(Offset point) => valueAt(
      ringShareAt(point, center, ringStart, target),
      caloriesGoal,
      _step,
    );

    void dragTo(Offset point) {
      dragged.value = valueAtPoint(point);
      onCaloriesChanged(dragged.value);
    }

    // A pan that never started is cancelled too (a tap); nothing to keep.
    void endDrag() {
      if (!dragging.value) return;
      dragging.value = false;
      onCaloriesChangeEnd(dragged.value);
    }

    final angle = (ringStart + share * 360) * math.pi / 180;
    final knob =
        center +
        Offset(math.sin(angle) * ringRadius, -math.cos(angle) * ringRadius);

    return Semantics(
      slider: true,
      label: context.l10n.foodCaloriesEatenLabel,
      value: '$caloriesEaten kcal',
      increasedValue: '${math.min(caloriesGoal, caloriesEaten + _step)} kcal',
      decreasedValue: '${math.max(0, caloriesEaten - _step)} kcal',
      onIncrease: () =>
          onCaloriesChangeEnd(math.min(caloriesGoal, caloriesEaten + _step)),
      onDecrease: () => onCaloriesChangeEnd(math.max(0, caloriesEaten - _step)),
      child: SizedBox.fromSize(
        size: size,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            CustomPaint(
              size: size,
              painter: _PlatePainter(share: share, portions: portions),
            ),
            // Where a finger grabs the ring: the rim and a bit around it.
            GestureDetector(
              onTapUp: (details) =>
                  onCaloriesChangeEnd(valueAtPoint(details.localPosition)),
              onPanStart: (details) {
                dragging.value = true;
                dragTo(details.localPosition);
              },
              onPanUpdate: (details) => dragTo(details.localPosition),
              onPanEnd: (_) => endDrag(),
              onPanCancel: endDrag,
              child: CustomPaint(size: size, painter: const _RimHitArea()),
            ),
            Positioned(
              left: knob.dx - 12,
              top: knob.dy - 12,
              child: IgnorePointer(
                child: SliderKnob(
                  size: 24,
                  border: 3,
                  color: CaloriesColors.ring,
                  dragging: dragging.value,
                  reached: target >= 1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// A portion's size: nothing at 0, the whole outline at the goal, a little
  /// over it past the goal, growing on a spring.
  double _usePortion(double share) => useGlide(
    math.min(1.15, share),
    duration: const Duration(milliseconds: 700),
    curve: Curves.easeOutBack,
  );
}

/// Where each portion lies in the well, from the plate's middle; how big
/// and how turned, in degrees.
const _places = {
  Macro.protein: (x: -4.0, y: -40.0, size: 150.0, turn: -10.0),
  Macro.fat: (x: -40.0, y: 38.0, size: 92.0, turn: 10.0),
  Macro.carbs: (x: 42.0, y: 31.0, size: 88.0, turn: -8.0),
};

const _ink = Color(0xFF292B26);

class _PlatePainter extends CustomPainter {
  const _PlatePainter({required this.share, required this.portions});

  final double share;
  final Map<Macro, double> portions;

  @override
  void paint(Canvas canvas, Size size) {
    const c = Plate.center;
    final plate = Rect.fromCircle(center: c, radius: Plate.plateRadius);
    final well = Rect.fromCircle(center: c, radius: Plate.wellRadius);

    // Its shadow on the table.
    canvas.drawOval(
      Rect.fromCenter(
        center: c + const Offset(0, Plate.plateRadius - 2),
        width: Plate.plateRadius * 0.78 * 2,
        height: 20,
      ),
      Paint()
        ..color = _ink.withValues(alpha: 0.2)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7),
    );
    // The plate, and the well a step lower.
    canvas
      ..drawCircle(
        c,
        Plate.plateRadius,
        Paint()
          ..shader = const RadialGradient(
            center: Alignment(-0.24, -0.4),
            radius: 0.85,
            colors: [Color(0xFFFFFFFF), Color(0xFFF6F5EE), Color(0xFFE5E5D9)],
            stops: [0, 0.7, 1],
          ).createShader(plate),
      )
      ..drawCircle(
        c,
        Plate.plateRadius,
        Paint()
          ..style = PaintingStyle.stroke
          ..color = _ink.withValues(alpha: 0.1),
      )
      ..drawCircle(
        c,
        Plate.wellRadius,
        Paint()..color = const Color(0xFFFFFEFA),
      )
      ..drawCircle(
        c,
        Plate.wellRadius,
        Paint()
          ..shader = RadialGradient(
            colors: [const Color(0x00FFFFFF), _ink.withValues(alpha: 0.08)],
            stops: const [0.8, 1],
          ).createShader(well),
      )
      ..drawCircle(
        c,
        Plate.wellRadius,
        Paint()
          ..style = PaintingStyle.stroke
          ..color = _ink.withValues(alpha: 0.06),
      );

    // The calories, around the rim.
    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = Plate.ringWidth;
    canvas.drawCircle(c, Plate.ringRadius, ring..color = CaloriesColors.soft);
    if (share > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: c, radius: Plate.ringRadius),
        (Plate.ringStart - 90) * math.pi / 180,
        share * 2 * math.pi,
        false,
        ring
          ..color = CaloriesColors.ring
          ..strokeCap = StrokeCap.round,
      );
    }

    for (final macro in Macro.values) {
      _portion(canvas, macro, portions[macro] ?? 0);
    }
  }

  void _portion(Canvas canvas, Macro macro, double grown) {
    final place = _places[macro]!;
    final food = macro.food;
    canvas
      ..save()
      ..translate(Plate.center.dx + place.x, Plate.center.dy + place.y)
      ..rotate(place.turn * math.pi / 180)
      ..scale(place.size / 64)
      ..translate(-32, -32);

    // The goal's portion: a faint shape, dashed until the goal is reached.
    canvas.drawPath(
      food.outline,
      Paint()..color = _ink.withValues(alpha: 0.025),
    );
    if (grown < 1) {
      final dash = Paint()
        ..style = PaintingStyle.stroke
        ..color = _ink.withValues(alpha: 0.3)
        ..strokeWidth = 1.1
        ..strokeCap = StrokeCap.round;
      for (final metric in food.outline.computeMetrics()) {
        for (var at = 0.0; at < metric.length; at += 6) {
          canvas.drawPath(metric.extractPath(at, at + 2.5), dash);
        }
      }
    }

    final portion = grown <= 0.01 ? 0.0 : 0.4 + 0.6 * grown;
    if (portion > 0) {
      canvas
        ..translate(32, 32)
        ..scale(portion)
        ..translate(-32, -32)
        ..drawPath(
          food.outline.shift(const Offset(0, 1.5)),
          Paint()
            ..color = _ink.withValues(alpha: 0.22)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.2),
        );
      food.paint(canvas);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_PlatePainter oldDelegate) =>
      oldDelegate.share != share || !_sameMap(oldDelegate.portions, portions);

  static bool _sameMap(Map<Macro, double> a, Map<Macro, double> b) =>
      Macro.values.every((macro) => a[macro] == b[macro]);
}

/// Takes touches only on the rim and a bit around it.
class _RimHitArea extends CustomPainter {
  const _RimHitArea();

  @override
  void paint(Canvas canvas, Size size) {}

  @override
  bool? hitTest(Offset position) =>
      ((position - Plate.center).distance - Plate.ringRadius).abs() <=
      (Plate.ringWidth + 22) / 2;

  @override
  bool shouldRepaint(_RimHitArea oldDelegate) => false;
}
