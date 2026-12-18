import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:gym_force/features/kpi/presentation/formatters/kpi_format.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/chart/chart_scale.dart';
import 'package:gym_force/shared/theme/app_colors.dart';

/// A line draws itself in this long.
const chartDrawMs = 900.0;

/// A dot pops in this long after the line has reached it.
const chartPopMs = 240.0;

/// The dashed line of a limit.
const chartLimitColor = Color(0x6B292B26);

const _grid = Color(0x14292B26);
const _gridStrong = Color(0x38292B26);

/// The small print of a chart: the values and the dates of its axes.
const chartAxisStyle = TextStyle(
  fontSize: 10,
  height: 1,
  fontFeatures: [FontFeature.tabularFigures()],
  color: AppColors.inkMuted,
);

/// The unit over an axis, and the names of limits.
const chartUnitStyle = TextStyle(
  fontSize: 9.5,
  height: 1,
  fontWeight: FontWeight.w600,
  fontFeatures: [FontFeature.tabularFigures()],
  color: AppColors.inkMuted,
);

/// Where a text is put against its point across: ending there, centred on
/// it or starting there.
enum ChartAnchor { end, middle, start }

/// Paints [text] with its vertical middle at [at]; across, [anchor] says
/// which side of the text meets [at].
void paintChartText(
  Canvas canvas,
  String text,
  Offset at, {
  TextStyle style = chartAxisStyle,
  ChartAnchor anchor = ChartAnchor.middle,
}) {
  final painter = TextPainter(
    text: TextSpan(text: text, style: style),
    textDirection: TextDirection.ltr,
  )..layout();
  final dx = switch (anchor) {
    ChartAnchor.end => -painter.width,
    ChartAnchor.middle => -painter.width / 2,
    ChartAnchor.start => 0.0,
  };
  painter
    ..paint(canvas, at + Offset(dx, -painter.height / 2))
    ..dispose();
}

/// Paints the gridlines with their values, the [unit] over the axis and
/// the dates of [marks] under it. [strong] marks a value with a heavier
/// line, e.g. the zero of a chart of changes.
void paintChartAxes(
  Canvas canvas,
  ChartPlot plot, {
  required List<double> steps,
  required String Function(double value) tick,
  required String unit,
  required List<DateTime> marks,
  required String locale,
  bool Function(double value)? strong,
}) {
  final line = Paint()..strokeWidth = 1;
  for (final step in steps) {
    final y = plot.y(step).roundToDouble() + 0.5;
    canvas.drawLine(
      Offset(plot.pad.left, y),
      Offset(plot.width - plot.pad.right, y),
      line..color = strong?.call(step) ?? false ? _gridStrong : _grid,
    );
    paintChartText(
      canvas,
      tick(step),
      Offset(plot.pad.left - 7, y),
      anchor: ChartAnchor.end,
    );
  }
  paintChartText(
    canvas,
    unit,
    Offset(plot.pad.left - 7, plot.pad.top - 12),
    style: chartUnitStyle,
    anchor: ChartAnchor.end,
  );
  for (final date in marks) {
    paintChartText(
      canvas,
      formatAxisDate(date, locale),
      Offset(plot.x(date), plot.height - 9),
    );
  }
}

/// Paints the hairline at the active stop.
void paintChartCrosshair(Canvas canvas, double x, double top, double bottom) {
  canvas.drawLine(
    Offset(x, top),
    Offset(x, bottom),
    Paint()
      ..color = const Color(0x47292B26)
      ..strokeWidth = 1,
  );
}

/// Paints a line from [from] to [to] in dashes of [dash] with gaps of
/// [gap].
void paintChartDashes(
  Canvas canvas,
  Offset from,
  Offset to,
  Paint paint, {
  double dash = 4,
  double gap = 3,
}) {
  final length = (to - from).distance;
  if (length == 0) return;
  final unit = (to - from) / length;
  for (var start = 0.0; start < length; start += dash + gap) {
    canvas.drawLine(
      from + unit * start,
      from + unit * math.min(start + dash, length),
      paint,
    );
  }
}

/// The line through [points].
Path chartLine(List<Offset> points) {
  final path = Path();
  for (final (index, point) in points.indexed) {
    index == 0
        ? path.moveTo(point.dx, point.dy)
        : path.lineTo(point.dx, point.dy);
  }
  return path;
}

/// The share of a line drawn [elapsedMs] after it started: it eases out
/// over [chartDrawMs].
double chartDrawnShare(double elapsedMs) {
  final t = (elapsedMs / chartDrawMs).clamp(0.0, 1.0);
  return 1 - math.pow(1 - t, 3).toDouble();
}

/// The first [share] of [path], by length.
Path chartPathStart(Path path, double share) {
  if (share >= 1) return path;
  final drawn = Path();
  if (share <= 0) return drawn;
  for (final metric in path.computeMetrics()) {
    drawn.addPath(metric.extractPath(0, metric.length * share), Offset.zero);
  }
  return drawn;
}

/// How big a dot at [share] of its line is [elapsedMs] after the line
/// started: nothing until the line reaches it, then it pops up, a little
/// past its size and back (0–1 and slightly over).
double chartDotScale(double elapsedMs, double share) {
  // The line eases out, so a dot's moment is that curve read backwards.
  final reached =
      (1 - math.pow(1 - share.clamp(0.0, 1.0), 1 / 3)) * chartDrawMs;
  final t = ((elapsedMs - reached) / chartPopMs).clamp(0.0, 1.0);
  if (t == 0) return 0;
  // Ease-out-back.
  const overshoot = 1.70158;
  final back = t - 1;
  return 1 + (overshoot + 1) * back * back * back + overshoot * back * back;
}
