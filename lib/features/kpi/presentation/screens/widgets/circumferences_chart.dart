import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:flutter/foundation.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/kpi/domain/entities/circumference_measurement.dart';
import 'package:gym_force/features/kpi/domain/entities/reference_period.dart';
import 'package:gym_force/features/kpi/domain/enums/body_part.dart';
import 'package:gym_force/features/kpi/domain/values/calendar_day.dart';
import 'package:gym_force/features/kpi/presentation/formatters/kpi_format.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/chart/chart_box.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/chart/chart_paint.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/chart/chart_scale.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/circumferences_limits.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/formatters/number_format.dart';
import 'package:material_ui/material_ui.dart';

/// The measurements of one body part on the chart of the circumferences,
/// oldest first, and the colour of its line.
typedef CircumferenceSeries = ({
  BodyPart part,
  Color color,
  List<CircumferenceMeasurement> entries,
});

/// A measurement read against the reference of its period.
typedef _Reading = ({
  CircumferenceMeasurement entry,
  bool isReference,
  double change,
});

/// A body part's measurements of one reference period: a line of its own,
/// which starts to draw [startMs] after the chart showed.
typedef _Stretch = ({List<_Reading> readings, double startMs});

/// A body part on the chart: a line for each of its reference periods.
typedef _PartLines = ({BodyPart part, Color color, List<_Stretch> stretches});

/// The waist, the arm, the chest and the thigh on one chart.
///
/// They are tens of centimetres apart, so each is drawn as its change from
/// its own reference measurement (0, a hollow dot): the first one, then the
/// first one at least six weeks later, and so on. When a new reference
/// takes over, the line starts again from 0. Over them lie [limits].
///
/// The lines draw themselves one after another. Running a finger along the
/// chart reads out the measurements of a day. [focus] brings a body part
/// forward and leaves only its own limits.
class CircumferencesChart extends HookWidget {
  const CircumferencesChart({
    super.key,
    required this.series,
    required this.limits,
    required this.focus,
    required this.locale,
  });

  /// The body parts with a measurement; at least one.
  final List<CircumferenceSeries> series;
  final List<CircumferenceLimits> limits;

  /// The body part brought forward; null when none is.
  final BodyPart? focus;
  final String locale;

  static const _periodDays = 6 * 7;
  static const _height = 240.0;

  /// Right: the names of the limits.
  static const _pad = EdgeInsets.fromLTRB(30, 24, 40, 22);
  static const _tickSizes = [0.5, 1.0, 2.0, 2.5, 5.0, 10.0, 20.0, 25.0, 50.0];

  /// Between one body part's line starting to draw and the next one's.
  static const _lineGapMs = 90.0;
  static const _tipWidth = 230.0;
  static const _focusDuration = Duration(milliseconds: 240);

  /// The measurements of each reference period, with their change from its
  /// reference.
  static List<List<_Reading>> _readingsOf(
    List<CircumferenceMeasurement> entries,
    List<ReferencePeriod<CircumferenceMeasurement>> periods,
  ) => [
    for (final (index, period) in periods.indexed)
      [
        for (final entry in entries)
          if (!entry.date.isBefore(period.from) &&
              (index == periods.length - 1 ||
                  entry.date.isBefore(periods[index + 1].from)))
            (
              entry: entry,
              isReference: entry == period.reference,
              change: (entry.mm - period.reference.mm) / 10,
            ),
      ],
  ];

  /// A measurement against its reference, e.g. "−3,6 cm".
  static String _against(_Reading reading, AppLocalizations l10n) =>
      reading.isReference
      ? l10n.kpiCircumferencesReference
      : '${l10n.formatSigned(reading.change)} cm';

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    // Where each body part stands, in the order of BodyPart.values:
    // 1 brought forward, -1 stepped back.
    final target = useMemoized(
      () => [
        for (final part in BodyPart.values)
          focus == null ? 0.0 : (part == focus ? 1.0 : -1.0),
      ],
      [focus],
    );

    final periods = [
      for (final part in series)
        referencePeriodsOf(
          part.entries,
          (entry) => entry.date,
          periodDays: _periodDays,
        ),
    ];
    // The days with a measurement, oldest first: where the finger stops.
    final days = {
      for (final part in series)
        for (final entry in part.entries) entry.date,
    }.toList()..sort();
    final end = periods
        .map((list) => list.last.to)
        .reduce((a, b) => a.isAfter(b) ? a : b);
    final from = days.first.plusDays(-3);
    final to = end.plusDays(2);

    final span = math.max(1, days.first.daysUntil(days.last));
    final lines = <_PartLines>[
      for (final (index, part) in series.indexed)
        (
          part: part.part,
          color: part.color,
          stretches: [
            for (final readings in _readingsOf(part.entries, periods[index]))
              (
                readings: readings,
                // A period's line starts to draw when the one before it
                // has got there.
                startMs:
                    index * _lineGapMs +
                    _reachedMs(
                      days.first.daysUntil(readings.first.entry.date) / span,
                    ),
              ),
          ],
        ),
    ];
    final lastStartMs = [
      for (final line in lines)
        for (final stretch in line.stretches) stretch.startMs,
    ].reduce(math.max);

    final values = [
      for (final line in lines)
        for (final stretch in line.stretches)
          for (final reading in stretch.readings) reading.change,
      // Half a centimetre of room past each limit.
      for (final group in limits)
        for (final change in group.changes) ...[change - 0.5, change + 0.5],
    ];
    final steps = chartTicks(
      values.reduce(math.min),
      values.reduce(math.max),
      4,
      _tickSizes,
    );
    final marks = chartWeekMarks(days.first, to);

    return TweenAnimationBuilder<List<double>>(
      tween: _StandingTween(end: target),
      duration: still ? Duration.zero : _focusDuration,
      curve: Curves.ease,
      builder: (context, standing, _) => ChartBox(
        height: _height,
        label: context.l10n.kpiCircumferencesChart,
        drawMs: chartDrawTime(lastStartMs),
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
          final day = active != null && active < days.length
              ? days[active]
              : null;
          // What each body part measured on the day under the finger.
          final rows = [
            if (day != null)
              for (final line in lines)
                for (final stretch in line.stretches)
                  for (final reading in stretch.readings)
                    if (reading.entry.date.isSameDay(day))
                      (line: line, reading: reading),
          ];
          final spoken = [
            for (final row in rows)
              context.l10n.kpiCircumferencesReading(
                context.l10n.bodyPartLabel(row.line.part),
                '${context.l10n.formatCm(row.reading.entry.mm)} cm',
                _against(row.reading, context.l10n),
              ),
          ];

          return ChartView(
            stops: [for (final day in days) plot.x(day)],
            painter: _CircumferencesPainter(
              locale: locale,
              plot: plot,
              steps: steps,
              marks: marks,
              limits: limits,
              lines: lines,
              standing: standing,
              day: day,
              elapsedMs: elapsedMs,
            ),
            tipWidth: _tipWidth,
            spoken: day == null
                ? null
                : '${formatShortDate(day, locale)}: ${spoken.join('; ')}',
            tip: day == null
                ? null
                : ChartTip(
                    children: [
                      Text(
                        formatShortDate(day, locale),
                        style: ChartTip.titleStyle,
                      ),
                      for (final row in rows)
                        _ReadingRow(
                          color: row.line.color,
                          name: context.l10n.bodyPartLabel(row.line.part),
                          change: _against(row.reading, context.l10n),
                          value:
                              '${context.l10n.formatCm(row.reading.entry.mm)} cm',
                          dimmed: focus != null && focus != row.line.part,
                        ),
                    ],
                  ),
          );
        },
      ),
    );
  }
}

/// A change on the axis: "+1", "0", "−2".
String _signedTick(double value, String locale) => value > 0
    ? '+${formatDecimal(value, locale)}'
    : value < 0
    ? '−${formatDecimal(-value, locale)}'
    : '0';

/// When a line reaches [share] of its way (0–1), in milliseconds after it
/// started: it eases out over [chartDrawMs].
double _reachedMs(double share) =>
    (1 - math.pow(1 - share.clamp(0.0, 1.0), 1 / 3)) * chartDrawMs;

/// Glides the standing of the body parts from one focus to the next.
class _StandingTween extends Tween<List<double>> {
  _StandingTween({required List<double> super.end});

  @override
  List<double> lerp(double t) {
    final from = begin!;
    return [
      for (final (index, level) in end!.indexed)
        lerpDouble(from[index], level, t)!,
    ];
  }
}

class _CircumferencesPainter extends CustomPainter {
  const _CircumferencesPainter({
    required this.locale,
    required this.plot,
    required this.steps,
    required this.marks,
    required this.limits,
    required this.lines,
    required this.standing,
    required this.day,
    required this.elapsedMs,
  });

  final String locale;
  final ChartPlot plot;
  final List<double> steps;
  final List<DateTime> marks;
  final List<CircumferenceLimits> limits;
  final List<_PartLines> lines;

  /// Where each body part stands, in the order of [BodyPart.values]: 1
  /// brought forward, -1 stepped back, 0 neither; between them on the way.
  final List<double> standing;

  /// The day under the finger; null when there is none.
  final DateTime? day;
  final double elapsedMs;

  static const _limitsFadeMs = 520.0;

  /// How far [part] has come forward (0–1).
  double _forward(BodyPart part) => math.max(0.0, standing[part.index]);

  /// How far [part] has stepped back (0–1).
  double _back(BodyPart part) => math.max(0.0, -standing[part.index]);

  @override
  void paint(Canvas canvas, Size size) {
    paintChartAxes(
      canvas,
      plot,
      steps: steps,
      tick: (value) => _signedTick(value, locale),
      locale: locale,
      unit: 'cm',
      marks: marks,
      strong: (value) => value == 0,
    );

    final fade = Curves.easeOut.transform(
      (elapsedMs / _limitsFadeMs).clamp(0.0, 1.0),
    );
    final right = plot.width - plot.pad.right;
    for (final group in limits) {
      // Limits stay while one of their body parts has not stepped back.
      final back = group.parts.map(_back).reduce(math.min);
      final opacity = fade * lerpDouble(1, 0.12, back)!;
      for (final change in group.changes) {
        final y = plot.y(change);
        paintCircumferenceLimit(
          canvas,
          group,
          Offset(plot.pad.left, y),
          Offset(right, y),
          opacity: opacity,
        );
        paintChartText(
          canvas,
          '${_signedTick(change, locale)} cm',
          Offset(right + 5, y),
          style: chartUnitStyle.copyWith(
            color: AppColors.inkMuted.withValues(alpha: opacity),
          ),
          anchor: ChartAnchor.start,
        );
      }
    }

    final at = day;
    if (at != null) {
      paintChartCrosshair(canvas, plot.x(at), plot.pad.top - 6, plot.baseline);
    }

    for (final line in lines) {
      // A body part steps back as a whole: its lines and dots do not show
      // through one another.
      final opacity = lerpDouble(1, 0.14, _back(line.part))!;
      if (opacity < 1) {
        canvas.saveLayer(
          null,
          Paint()..color = const Color(0xFF000000).withValues(alpha: opacity),
        );
      }

      final drawn = [
        for (final stretch in line.stretches)
          (
            stretch: stretch,
            points: [
              for (final reading in stretch.readings)
                plot.at(reading.entry.date, reading.change),
            ],
          ),
      ];
      final stroke = Paint()
        ..color = line.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2 + 0.75 * _forward(line.part)
        ..strokeJoin = StrokeJoin.round;
      for (final (:stretch, :points) in drawn) {
        canvas.drawPath(
          chartPathStart(
            chartLine(points),
            chartDrawnShare(elapsedMs - stretch.startMs),
          ),
          stroke,
        );
      }
      for (final (:stretch, :points) in drawn) {
        final sinceLine = elapsedMs - stretch.startMs;
        final shares = chartLengthShares(points);
        for (final (index, reading) in stretch.readings.indexed) {
          final isActive = at != null && reading.entry.date.isSameDay(at);
          final scale =
              chartDotScale(sinceLine, shares[index]) * (isActive ? 1.5 : 1);
          if (scale <= 0) continue;
          final isReference = reading.isReference;
          final radius = (isReference ? 4.5 : 4) * scale;
          // A reference is hollow; the others have a ring of the card's
          // colour.
          canvas
            ..drawCircle(
              points[index],
              radius,
              Paint()
                ..color = isReference ? const Color(0xFFFFFFFF) : line.color,
            )
            ..drawCircle(
              points[index],
              radius,
              Paint()
                ..color = isReference ? line.color : AppColors.surface
                ..style = PaintingStyle.stroke
                ..strokeWidth = 2,
            );
        }
      }

      if (opacity < 1) canvas.restore();
    }
  }

  // The steps, the dates and the limits come from the same build as the
  // lines, so the lines stand for them.
  @override
  bool shouldRepaint(_CircumferencesPainter oldDelegate) =>
      oldDelegate.locale != locale ||
      oldDelegate.elapsedMs != elapsedMs ||
      oldDelegate.day != day ||
      oldDelegate.plot.width != plot.width ||
      !listEquals(oldDelegate.standing, standing) ||
      !identical(oldDelegate.lines, lines);
}

/// A body part in the readout: a short stroke of its [color], its [name],
/// the [change] from its reference and the [value] measured.
class _ReadingRow extends StatelessWidget {
  const _ReadingRow({
    required this.color,
    required this.name,
    required this.change,
    required this.value,
    required this.dimmed,
  });

  final Color color;
  final String name;
  final String change;
  final String value;

  /// Whether another body part is brought forward.
  final bool dimmed;

  @override
  Widget build(BuildContext context) => Opacity(
    opacity: dimmed ? 0.5 : 1,
    child: Row(
      spacing: 7,
      children: [
        Container(
          width: 10,
          height: 3,
          decoration: BoxDecoration(
            color: color,
            borderRadius: const BorderRadius.all(Radius.circular(2)),
          ),
        ),
        Expanded(
          child: Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12.5,
              height: 1.35,
              color: AppColors.inkMuted,
            ),
          ),
        ),
        Text(change, style: ChartTip.subStyle),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12.5,
            height: 1.35,
            fontWeight: FontWeight.w600,
            fontFeatures: [FontFeature.tabularFigures()],
            color: AppColors.ink,
          ),
        ),
      ],
    ),
  );
}
