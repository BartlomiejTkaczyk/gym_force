import 'package:flutter/widgets.dart';
import 'package:gym_force/features/kpi/domain/enums/body_part.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/chart/chart_paint.dart';
import 'package:gym_force/shared/l10n/l10n.dart';

/// The limits on the chart of the circumferences: how far a body part may
/// be from its reference measurement, in centimetres.
///
/// The waist may grow by 1 cm and shrink by 2 cm; its lines are dashed. The
/// arm, the chest and the thigh should not shrink, and a change under
/// 0.5 cm either way is no change, so their lines lie 0.5 cm above and
/// below the reference; they are dotted.
enum CircumferenceLimits {
  waist(parts: [BodyPart.waist], changes: [1, -2]),
  limbs(parts: BodyPart.limbs, changes: [0.5, -0.5]);

  const CircumferenceLimits({required this.parts, required this.changes});

  /// The body parts these limits are for.
  final List<BodyPart> parts;

  /// The limits, as changes from the reference.
  final List<double> changes;

  /// Says whose limits these are, under the chart.
  String label(AppLocalizations l10n) => switch (this) {
    waist => l10n.kpiCircumferencesWaistLimits,
    limbs => l10n.kpiCircumferencesOtherLimits,
  };

  /// The limits to draw when [parts] are on the chart: those with one of
  /// them.
  static List<CircumferenceLimits> of(Iterable<BodyPart> parts) => [
    for (final limits in values)
      if (parts.any(limits.parts.contains)) limits,
  ];

  /// Whether these limits step back when [focus] is brought forward: only
  /// its own limits stay.
  bool stepsBackFor(BodyPart? focus) => focus != null && !parts.contains(focus);
}

/// Paints the line of [limits] from [from] to [to], also for the legend:
/// dashes for the waist, dots for the others.
void paintCircumferenceLimit(
  Canvas canvas,
  CircumferenceLimits limits,
  Offset from,
  Offset to, {
  double opacity = 1,
}) {
  final paint = Paint()
    ..color = chartLimitColor.withValues(alpha: chartLimitColor.a * opacity);
  switch (limits) {
    case CircumferenceLimits.waist:
      paintChartDashes(canvas, from, to, paint..strokeWidth = 1.25);
    case CircumferenceLimits.limbs:
      paintChartDashes(
        canvas,
        from,
        to,
        paint
          ..strokeWidth = 2
          ..strokeCap = StrokeCap.round,
        dash: 0.1,
        gap: 3.2,
      );
  }
}
