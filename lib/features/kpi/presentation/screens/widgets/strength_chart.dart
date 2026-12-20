import 'dart:math' as math;

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/kpi/domain/values/calendar_day.dart';
import 'package:gym_force/features/kpi/presentation/formatters/kpi_format.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/chart/chart_box.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/chart/chart_paint.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/chart/chart_scale.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/chart/legend_chip.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/strength_plan_name.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/strength_series.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/formatters/number_format.dart';
import 'package:material_ui/material_ui.dart';

/// Siła as a chart: a line per exercise through its heaviest weight on each
/// training, and under it the exercises by plan.
///
/// The lines draw themselves one after another when the chart shows.
/// Running a finger along it reads out a training. Tapping an exercise
/// under the chart brings its line forward, with the repetitions written in
/// its dots, and fades the others; tapping it again undoes it.
class StrengthChart extends StatelessWidget {
  const StrengthChart({
    super.key,
    required this.plans,
    required this.chosenId,
    required this.onChosen,
  });

  /// The plans to show, each with a result. Never empty.
  final List<StrengthPlan> plans;

  /// The exercise brought forward; null when none is.
  final String? chosenId;

  /// Called with the exercise to bring forward, or null to let it go.
  final ValueChanged<String?> onChosen;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Plot(plans: plans, chosenId: chosenId),
        const SizedBox(height: 12),
        for (final plan in plans) ...[
          StrengthPlanName(name: context.l10n.commonTrainingPlanName(plan.id)),
          Padding(
            padding: const EdgeInsets.only(top: 5, bottom: 10),
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final exercise in plan.exercises)
                  LegendChip(
                    color: exercise.color,
                    name: exercise.name,
                    chosen: exercise.id == chosenId,
                    dimmed: chosenId != null && exercise.id != chosenId,
                    onTap: () =>
                        onChosen(exercise.id == chosenId ? null : exercise.id),
                  ),
              ],
            ),
          ),
        ],
        LegendHint(context.l10n.kpiStrengthChartHint),
      ],
    ),
  );
}

/// A dot of the exercise brought forward swells for this long.
const _swellMs = 420.0;

/// Between one dot starting to swell and the next.
const _swellGapMs = 35.0;

/// The exercise brought forward takes this long to step back.
const _stepBackMs = 320;

class _Plot extends HookWidget {
  const _Plot({required this.plans, required this.chosenId});

  final List<StrengthPlan> plans;
  final String? chosenId;

  static const _height = 240.0;

  /// Top: the unit over the axis; bottom: the dates.
  static const _pad = EdgeInsets.fromLTRB(30, 24, 12, 22);
  static const _tickSizes = [1.0, 2.0, 2.5, 5.0, 10.0, 20.0, 25.0, 50.0];

  /// Between one line starting to draw and the next.
  static const _lineGapMs = 45.0;
  static const _tipWidth = 264.0;

  static String _resultOf(StrengthPoint point, AppLocalizations l10n) =>
      '${l10n.formatKg(point.topWeightGrams)} kg × ${point.topReps}';

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final still = MediaQuery.disableAnimationsOf(context);
    final chosenId = this.chosenId;

    final exercises = useMemoized(
      () => [for (final plan in plans) ...plan.exercises],
      [plans],
    );
    // The training days, oldest first: where the finger stops.
    final days = useMemoized(() {
      final days = <DateTime>[];
      for (final plan in plans) {
        for (final date in plan.dates) {
          if (!days.any(date.isSameDay)) days.add(date);
        }
      }
      return days..sort();
    }, [plans]);

    final from = days.first.plusDays(-2);
    final to = days.last.plusDays(2);
    final weights = [
      for (final exercise in exercises)
        for (final point in exercise.points) point.kg,
    ];
    final ticks = chartTicks(
      weights.reduce(math.min),
      weights.reduce(math.max),
      5,
      _tickSizes,
    );

    // The exercise last brought forward stays drawn on top while it steps
    // back.
    final held = useRef(chosenId);
    if (chosenId != null) held.value = chosenId;

    // The others fade; the dots of the chosen one swell one after another.
    final mostPoints = exercises
        .map((exercise) => exercise.points.length)
        .reduce(math.max);
    final swellAllMs = _swellMs + (mostPoints - 1) * _swellGapMs;
    final fade = useAnimationController(
      duration: const Duration(milliseconds: 240),
    );
    final swell = useAnimationController(
      duration: Duration(milliseconds: swellAllMs.round()),
      reverseDuration: const Duration(milliseconds: _stepBackMs),
    );
    useEffect(() {
      if (chosenId != null) {
        still ? fade.value = 1 : fade.forward();
        still ? swell.value = 1 : swell.forward(from: 0);
      } else {
        still ? fade.value = 0 : fade.reverse();
        still ? swell.value = 0 : swell.reverse();
      }
      return null;
    }, [chosenId, still]);

    return ChartBox(
      height: _height,
      label: context.l10n.kpiStrengthChartLabel,
      drawMs: chartDrawTime((exercises.length - 1) * _lineGapMs),
      builder: (width, active, elapsedMs) {
        final plot = ChartPlot(
          width: width,
          height: _height,
          pad: _pad,
          from: from,
          to: to,
          low: ticks.first,
          high: ticks.last,
        );
        final day = active != null && active < days.length
            ? days[active]
            : null;
        // What was done that day.
        final results = [
          if (day != null)
            for (final exercise in exercises)
              if (exercise.pointOn(day) case final point?)
                (exercise: exercise, point: point),
        ];
        final dayPlans = day == null
            ? ''
            : plans
                  .where((plan) => plan.dates.any(day.isSameDay))
                  .map((plan) => context.l10n.commonTrainingPlanName(plan.id))
                  .join(', ');

        return ChartView(
          stops: [for (final day in days) plot.x(day)],
          tipWidth: _tipWidth,
          painter: _StrengthPainter(
            locale: locale,
            plot: plot,
            ticks: ticks,
            marks: chartWeekMarks(days.first, to),
            exercises: exercises,
            activeDay: day,
            heldId: held.value,
            fade: fade,
            swell: swell,
            swellAllMs: swellAllMs,
            elapsedMs: elapsedMs,
          ),
          spoken: day == null
              ? null
              : context.l10n.kpiStrengthChartReading(
                  formatShortDate(day, locale),
                  dayPlans,
                  results
                      .map(
                        (result) =>
                            '${result.exercise.name} ${_resultOf(result.point, context.l10n)}',
                      )
                      .join(', '),
                ),
          tip: day == null
              ? null
              : ChartTip(
                  children: [
                    Text(
                      '${formatShortDate(day, locale)} · $dayPlans',
                      style: ChartTip.titleStyle,
                    ),
                    for (final result in results)
                      ChartTipRow(
                        color: result.exercise.color,
                        name: result.exercise.name,
                        value: _resultOf(result.point, context.l10n),
                        dimmed:
                            chosenId != null && chosenId != result.exercise.id,
                      ),
                  ],
                ),
        );
      },
    );
  }
}

class _StrengthPainter extends CustomPainter {
  _StrengthPainter({
    required this.locale,
    required this.plot,
    required this.ticks,
    required this.marks,
    required this.exercises,
    required this.activeDay,
    required this.heldId,
    required this.fade,
    required this.swell,
    required this.swellAllMs,
    required this.elapsedMs,
  }) : super(repaint: Listenable.merge([fade, swell]));

  final String locale;
  final ChartPlot plot;
  final List<double> ticks;
  final List<DateTime> marks;

  /// One line each, in the order they draw themselves.
  final List<StrengthSeries> exercises;

  /// The day under the finger; null when it is off the chart.
  final DateTime? activeDay;

  /// The exercise brought forward, or the last one that was.
  final String? heldId;

  /// How far the other exercises have faded (0–1).
  final Animation<double> fade;

  /// How far the exercise brought forward has come: forwards its dots
  /// swell one after another over [swellAllMs], backwards it steps back.
  final Animation<double> swell;
  final double swellAllMs;
  final double elapsedMs;

  static const _fadedOpacity = 0.14;
  static const _spring = Cubic(0.34, 1.56, 0.64, 1);
  static const _glide = Cubic(0.32, 0.72, 0, 1);
  static const _repsStyle = TextStyle(
    fontSize: 10,
    height: 1,
    fontWeight: FontWeight.w700,
    fontFeatures: [FontFeature.tabularFigures()],
    color: Color(0xFFFFFFFF),
  );

  bool _isActive(StrengthPoint point) =>
      activeDay?.isSameDay(point.date) ?? false;

  List<Offset> _pointsOf(StrengthSeries exercise) => [
    for (final point in exercise.points) plot.at(point.date, point.kg),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    paintChartAxes(
      canvas,
      plot,
      steps: ticks,
      tick: (value) => formatDecimal(value, locale),
      locale: locale,
      unit: 'kg',
      marks: marks,
    );

    final day = activeDay;
    if (day != null) {
      paintChartCrosshair(canvas, plot.x(day), plot.pad.top - 6, plot.baseline);
    }

    final faded = Curves.ease.transform(fade.value);
    for (final (index, exercise) in exercises.indexed) {
      final opacity = exercise.id == heldId
          ? 1.0
          : 1 - (1 - _fadedOpacity) * faded;
      // A faded line and its dots fade as one.
      if (opacity < 1) {
        canvas.saveLayer(
          Offset.zero & size,
          Paint()..color = Color.fromRGBO(0, 0, 0, opacity),
        );
      }
      _paintSeries(canvas, exercise, elapsedMs - index * _Plot._lineGapMs);
      if (opacity < 1) canvas.restore();
    }

    // The exercise brought forward, over the others.
    final held = exercises
        .where((exercise) => exercise.id == heldId)
        .firstOrNull;
    if (held != null && swell.value > 0) _paintForward(canvas, size, held);
  }

  /// A line through the heaviest weights, drawn for [sinceMs], and a dot
  /// on each training it has reached.
  void _paintSeries(Canvas canvas, StrengthSeries exercise, double sinceMs) {
    final points = _pointsOf(exercise);
    canvas.drawPath(
      chartPathStart(chartLine(points), chartDrawnShare(sinceMs)),
      Paint()
        ..color = exercise.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeJoin = StrokeJoin.round,
    );

    final shares = chartLengthShares(points);
    final fill = Paint()..color = exercise.color;
    final ring = Paint()
      ..color = AppColors.surface
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    for (final (index, point) in points.indexed) {
      final scale =
          chartDotScale(sinceMs, shares[index]) *
          (_isActive(exercise.points[index]) ? 1.5 : 1);
      if (scale <= 0) continue;
      canvas
        ..drawCircle(point, 4 * scale, fill)
        ..drawCircle(point, 4 * scale, ring);
    }
  }

  /// A thicker line, and the repetitions in its dots.
  void _paintForward(Canvas canvas, Size size, StrengthSeries exercise) {
    // Coming forward: the line shows at once and the dots swell one after
    // another. Stepping back: the dots shrink, then all of it fades.
    final coming = swell.status.isForwardOrCompleted;
    final ms = coming
        ? swell.value * swellAllMs
        : (1 - swell.value) * _stepBackMs;
    final opacity = coming
        ? (ms / 100).clamp(0.0, 1.0)
        : 1 - ((ms - 140) / 180).clamp(0.0, 1.0);
    if (opacity <= 0) return;

    final points = _pointsOf(exercise);
    if (opacity < 1) {
      canvas.saveLayer(
        Offset.zero & size,
        Paint()..color = Color.fromRGBO(0, 0, 0, opacity),
      );
    }
    canvas.drawPath(
      chartLine(points),
      Paint()
        ..color = exercise.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round,
    );

    final fill = Paint()..color = exercise.color;
    for (final (index, point) in points.indexed) {
      final double grown;
      final double written;
      if (coming) {
        final sinceMs = ms - index * _swellGapMs;
        grown =
            0.44 +
            0.56 * _spring.transform((sinceMs / _swellMs).clamp(0.0, 1.0));
        written = ((sinceMs - 120) / 260).clamp(0.0, 1.0);
      } else {
        grown = 1 - 0.56 * _glide.transform((ms / 260).clamp(0.0, 1.0));
        written = 1 - (ms / 120).clamp(0.0, 1.0);
      }
      final scale = grown * (_isActive(exercise.points[index]) ? 1.16 : 1);

      canvas
        ..save()
        ..translate(point.dx, point.dy)
        ..scale(scale)
        ..drawCircle(Offset.zero, 9, fill)
        ..drawCircle(
          Offset.zero,
          9,
          // The ring keeps its width whatever the dot's size.
          Paint()
            ..color = AppColors.surface
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2 / scale,
        );
      if (written > 0) {
        paintChartText(
          canvas,
          '${exercise.points[index].topReps}',
          Offset.zero,
          style: _repsStyle.copyWith(
            color: Color.fromRGBO(255, 255, 255, written),
          ),
        );
      }
      canvas.restore();
    }
    if (opacity < 1) canvas.restore();
  }

  @override
  bool shouldRepaint(_StrengthPainter oldDelegate) =>
      oldDelegate.locale != locale ||
      oldDelegate.elapsedMs != elapsedMs ||
      oldDelegate.activeDay != activeDay ||
      oldDelegate.heldId != heldId ||
      oldDelegate.plot.width != plot.width ||
      !identical(oldDelegate.exercises, exercises);
}
