import 'package:flutter/foundation.dart';
import 'package:gym_force/features/kpi/domain/entities/reference_period.dart';
import 'package:gym_force/features/kpi/domain/entities/weight_measurement.dart';
import 'package:gym_force/features/kpi/domain/values/calendar_day.dart';
import 'package:gym_force/features/kpi/presentation/formatters/kpi_format.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/card_head.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/chart/chart_box.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/chart/chart_paint.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/chart/chart_scale.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/glass_card.dart';
import 'package:gym_force/shared/ui/formatters/number_format.dart';
import 'package:material_ui/material_ui.dart';

/// Waga on the full view of KPI: a dot per weigh-in, joined by a line, on a
/// time axis with a date every week.
///
/// Two dashed limits, each a set distance from its own reference weigh-in
/// (a hollow dot): the upper one's reference changes every 12 weeks, the
/// lower one's every 2 weeks, so its line steps with it. The room between
/// the two is lightly tinted, so a weigh-in outside it stands out. Running
/// a finger along the chart reads out a weigh-in and how far it is from its
/// references.
class WeightCard extends StatelessWidget {
  const WeightCard({super.key, required this.weights});

  /// Every weigh-in, oldest first.
  final List<WeightMeasurement> weights;

  @override
  Widget build(BuildContext context) {
    final latest = weights.lastOrNull;
    final locale = Localizations.localeOf(context).toLanguageTag();

    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CardHead(
            icon: Icons.monitor_weight_outlined,
            title: context.l10n.commonWeight,
            note: latest == null
                ? context.l10n.kpiNoMeasurements
                : context.l10n.kpiWeightLatest(
                    '${context.l10n.formatKg(latest.grams)} kg',
                    formatShortDate(latest.date, locale),
                  ),
          ),
          if (weights.isEmpty)
            CardEmptyNote(context.l10n.kpiChartAwaitingMeasurement)
          else
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: _WeightChart(weights: weights, locale: locale),
            ),
        ],
      ),
    );
  }
}

/// A limit of the weight: [kg] away from its reference, which changes
/// every [periodDays].
typedef _Limit = ({double kg, int periodDays});

/// A limit over one reference period, in the chart's pixels.
typedef _LimitStep = ({double x1, double x2, double y});

class _WeightChart extends StatelessWidget {
  const _WeightChart({required this.weights, required this.locale});

  final List<WeightMeasurement> weights;
  final String locale;

  static const _upper = (kg: 0.5, periodDays: 12 * 7);
  static const _lower = (kg: -0.5, periodDays: 2 * 7);

  static const _height = 200.0;

  /// Right: the names of the limits.
  static const _pad = EdgeInsets.fromLTRB(30, 24, 44, 22);
  static const _tickSizes = [0.2, 0.25, 0.5, 1.0, 2.0, 2.5, 5.0, 10.0];

  /// The limits show first, then the line draws.
  static const _lineStartMs = 260.0;

  static List<ReferencePeriod<WeightMeasurement>> _periodsOf(
    List<WeightMeasurement> weights,
    _Limit limit,
  ) => referencePeriodsOf(
    weights,
    (entry) => entry.date,
    periodDays: limit.periodDays,
  );

  @override
  Widget build(BuildContext context) {
    final upperPeriods = _periodsOf(weights, _upper);
    final lowerPeriods = _periodsOf(weights, _lower);
    // The chart ends where the shortest period does: a 12-week line is not
    // drawn ahead to its end.
    final end = upperPeriods.last.to.isBefore(lowerPeriods.last.to)
        ? upperPeriods.last.to
        : lowerPeriods.last.to;
    final from = weights.first.date.plusDays(-2);
    final to = end.plusDays(2);

    final values = [
      for (final entry in weights) entry.kg,
      for (final period in upperPeriods) period.reference.kg + _upper.kg,
      for (final period in lowerPeriods) period.reference.kg + _lower.kg,
    ];
    final steps = chartTicks(
      values.reduce((a, b) => a < b ? a : b),
      values.reduce((a, b) => a > b ? a : b),
      4,
      _tickSizes,
    );

    // The references a weigh-in is read against: each limit's last one on
    // or before it, one per day.
    List<WeightMeasurement> referencesOf(WeightMeasurement entry) {
      final references = <WeightMeasurement>[];
      for (final periods in [upperPeriods, lowerPeriods]) {
        final reference = periods
            .lastWhere((period) => !period.from.isAfter(entry.date))
            .reference;
        if (!references.contains(reference)) references.add(reference);
      }
      return references;
    }

    List<String> notesOf(WeightMeasurement entry) {
      final references = referencesOf(entry);
      return [
        if (references.contains(entry)) context.l10n.kpiReferenceMeasurement,
        for (final reference in references)
          if (reference != entry)
            context.l10n.kpiWeightChangeSince(
              '${context.l10n.formatSigned(entry.kg - reference.kg)} kg',
              formatShortDate(reference.date, locale),
            ),
      ];
    }

    final referenceDays = {
      for (final period in [...upperPeriods, ...lowerPeriods]) period.from,
    };

    return ChartBox(
      height: _height,
      label: context.l10n.commonWeight,
      drawMs: chartDrawTime(_lineStartMs),
      builder: (width, active, elapsedMs) {
        final plot = ChartPlot(
          width: width,
          height: _height,
          pad: _pad,
          from: from,
          to: to,
          low: steps.first,
          high: steps.last,
        );

        // Each limit as steps, left to right, as far as the chart goes.
        List<_LimitStep> stepsOf(
          List<ReferencePeriod<WeightMeasurement>> periods,
          _Limit limit,
        ) => [
          for (final period in periods)
            if (period.from.isBefore(end))
              (
                x1: plot.x(period.from),
                x2: plot.x(period.to.isBefore(end) ? period.to : end),
                y: plot.y(period.reference.kg + limit.kg),
              ),
        ];

        final points = [
          for (final entry in weights) plot.at(entry.date, entry.kg),
        ];
        final picked = active == null ? null : weights[active];

        return ChartView(
          stops: [for (final point in points) point.dx],
          painter: _WeightPainter(
            locale: locale,
            plot: plot,
            ticks: steps,
            marks: chartWeekMarks(weights.first.date, to),
            upper: stepsOf(upperPeriods, _upper),
            lower: stepsOf(lowerPeriods, _lower),
            points: points,
            references: [
              for (final entry in weights) referenceDays.contains(entry.date),
            ],
            active: active,
            elapsedMs: elapsedMs,
          ),
          spoken: picked == null
              ? null
              : [
                  context.l10n.kpiWeightPoint(
                    formatShortDate(picked.date, locale),
                    '${context.l10n.formatKg(picked.grams)} kg',
                  ),
                  ...notesOf(picked),
                ].join(', '),
          tip: picked == null
              ? null
              : ChartTip(
                  children: [
                    Text(
                      '${context.l10n.formatKg(picked.grams)} kg',
                      style: ChartTip.leadStyle,
                    ),
                    Text(
                      formatShortDate(picked.date, locale),
                      style: ChartTip.titleStyle,
                    ),
                    for (final note in notesOf(picked))
                      Text(note, style: ChartTip.subStyle),
                  ],
                ),
        );
      },
    );
  }
}

class _WeightPainter extends CustomPainter {
  const _WeightPainter({
    required this.locale,
    required this.plot,
    required this.ticks,
    required this.marks,
    required this.upper,
    required this.lower,
    required this.points,
    required this.references,
    required this.active,
    required this.elapsedMs,
  });

  final String locale;
  final ChartPlot plot;
  final List<double> ticks;
  final List<DateTime> marks;
  final List<_LimitStep> upper;
  final List<_LimitStep> lower;

  /// Where each weigh-in is, oldest first.
  final List<Offset> points;

  /// Whether each weigh-in is a reference of a limit.
  final List<bool> references;
  final int? active;
  final double elapsedMs;

  static const _color = Color(0xFFD96931);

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

    // Each limit around its references, and the room between the two.
    final fade = (elapsedMs / 320).clamp(0.0, 1.0);
    if (upper.isNotEmpty && lower.isNotEmpty) {
      final room = Path()..moveTo(upper.first.x1, upper.first.y);
      for (final step in upper) {
        room
          ..lineTo(step.x1, step.y)
          ..lineTo(step.x2, step.y);
      }
      for (final step in lower.reversed) {
        room
          ..lineTo(step.x2, step.y)
          ..lineTo(step.x1, step.y);
      }
      canvas.drawPath(
        room..close(),
        Paint()..color = _color.withValues(alpha: 0.07 * fade),
      );
    }
    final limit = Paint()
      ..color = chartLimitColor.withValues(alpha: chartLimitColor.a * fade)
      ..strokeWidth = 1.25;
    for (final (steps, name) in [
      (upper, '+${formatDecimal(0.5, locale)} kg'),
      (lower, '−${formatDecimal(0.5, locale)} kg'),
    ]) {
      for (final step in steps) {
        paintChartDashes(
          canvas,
          Offset(step.x1, step.y),
          Offset(step.x2, step.y),
          limit,
        );
      }
      if (steps.isNotEmpty) {
        paintChartText(
          canvas,
          name,
          Offset(steps.last.x2 + 5, steps.last.y),
          style: chartUnitStyle.copyWith(
            color: AppColors.inkMuted.withValues(alpha: fade),
          ),
          anchor: ChartAnchor.start,
        );
      }
    }

    final at = active;
    if (at != null) {
      paintChartCrosshair(
        canvas,
        points[at].dx,
        plot.pad.top - 6,
        plot.baseline,
      );
    }

    final sinceLine = elapsedMs - _WeightChart._lineStartMs;
    canvas.drawPath(
      chartPathStart(chartLine(points), chartDrawnShare(sinceLine)),
      Paint()
        ..color = _color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeJoin = StrokeJoin.round,
    );

    final shares = chartLengthShares(points);
    for (final (index, point) in points.indexed) {
      final scale =
          chartDotScale(sinceLine, shares[index]) * (index == at ? 1.5 : 1);
      if (scale <= 0) continue;
      final isReference = references[index];
      // A reference is hollow; the others have a ring of the card's colour.
      canvas
        ..drawCircle(
          point,
          (isReference ? 4.5 : 3.75) * scale,
          Paint()..color = isReference ? const Color(0xFFFFFFFF) : _color,
        )
        ..drawCircle(
          point,
          (isReference ? 4.5 : 3.75) * scale,
          Paint()
            ..color = isReference ? _color : AppColors.surface
            ..style = PaintingStyle.stroke
            ..strokeWidth = isReference ? 2 : 1.5,
        );
    }
  }

  @override
  bool shouldRepaint(_WeightPainter oldDelegate) =>
      oldDelegate.locale != locale ||
      oldDelegate.elapsedMs != elapsedMs ||
      oldDelegate.active != active ||
      !listEquals(oldDelegate.points, points) ||
      !listEquals(oldDelegate.references, references) ||
      !listEquals(oldDelegate.ticks, ticks);
}
