import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:health_force_mockup/features/kpi/domain/values/calendar_day.dart';

/// Round steps for an axis from [low] to [high], about [count] of them;
/// [sizes] are the steps to pick from, smallest first.
List<double> chartTicks(
  double low,
  double high,
  int count,
  List<double> sizes,
) {
  final raw = (high - low) / count;
  final step = sizes.firstWhere(
    (size) => size >= raw,
    orElse: () => sizes.last * 2,
  );
  final from = (low / step).floor() * step;
  final to = (high / step).ceil() * step;
  return [
    for (var value = from; value <= to + 1e-9; value += step)
      (value * 100).round() / 100,
  ];
}

/// A date under the axis every week from [first] to [to]; every other one
/// when there are many.
List<DateTime> chartWeekMarks(DateTime first, DateTime to) {
  final marks = [
    for (var date = first; !date.isAfter(to); date = date.plusDays(7)) date,
  ];
  if (marks.length <= 8) return marks;
  return [
    for (final (index, date) in marks.indexed)
      if (index.isEven) date,
  ];
}

/// Where the values of a chart go on the screen: days from [from] to [to]
/// across, values from [low] to [high] upwards, inside the [pad] of a box
/// [width] by [height].
class ChartPlot {
  const ChartPlot({
    required this.width,
    required this.height,
    required this.pad,
    required this.from,
    required this.to,
    required this.low,
    required this.high,
  });

  final double width;
  final double height;

  /// Room for the values on the left, the unit on top and the dates at the
  /// bottom.
  final EdgeInsets pad;
  final DateTime from;
  final DateTime to;
  final double low;
  final double high;

  /// The line the plot stands on.
  double get baseline => height - pad.bottom;

  double x(DateTime date) =>
      pad.left +
      from.daysUntil(date) /
          math.max(1, from.daysUntil(to)) *
          (width - pad.horizontal);

  double y(double value) {
    final span = high - low;
    return pad.top +
        (1 - (value - low) / (span == 0 ? 1 : span)) * (baseline - pad.top);
  }

  Offset at(DateTime date, double value) => Offset(x(date), y(value));
}

/// How far along the line through [points] each of them is, as a share of
/// its length (0–1).
List<double> chartLengthShares(List<Offset> points) {
  var total = 0.0;
  final along = [
    for (final (index, point) in points.indexed)
      index == 0 ? 0.0 : (total += (point - points[index - 1]).distance),
  ];
  return [for (final length in along) total == 0 ? 0.0 : length / total];
}
