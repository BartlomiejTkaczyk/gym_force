import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/formatters/time_format.dart';

/// One day in the chart: its night as a column from [from] to [to], in
/// minutes since noon, or an empty place when there is none.
class NightColumn {
  const NightColumn({
    required this.label,
    required this.spoken,
    this.from,
    this.to,
    this.accent = false,
  });

  /// Under the axis, e.g. "Pt".
  final String label;

  /// For screen readers: the night's name, how long it was and what a tap
  /// does.
  final String spoken;

  final int? from;
  final int? to;

  /// Whether the column stands out, as the latest one does; the others are
  /// paler.
  final bool accent;

  bool get empty => from == null || to == null;
}

/// Floating columns on a scale that runs downwards: the clock through the
/// night, evening at the top and morning at the bottom. A day without a
/// night has a dashed place with a plus.
///
/// Each day can be tapped: [onPick] gets its index.
class NightRangeChart extends HookWidget {
  const NightRangeChart({
    super.key,
    required this.label,
    required this.columns,
    required this.top,
    required this.bottom,
    required this.onPick,
  });

  /// What the chart shows, for screen readers.
  final String label;
  final List<NightColumn> columns;

  /// The scale's ends, in minutes since noon.
  final int top;
  final int bottom;

  final ValueChanged<int> onPick;

  static const _height = 168.0;

  static const _tickStyle = TextStyle(
    fontSize: 10.5,
    color: AppColors.inkMuted,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  double _axisWidth(Iterable<String> labels) {
    final painter = TextPainter(textDirection: TextDirection.ltr);
    var largest = 0.0;
    for (final label in labels) {
      painter
        ..text = TextSpan(text: label, style: _tickStyle)
        ..layout();
      largest = math.max(largest, painter.width);
    }
    painter.dispose();
    return math.max(38, largest.ceilToDouble() + 8);
  }

  @override
  Widget build(BuildContext context) {
    final hovered = useState<int?>(null);
    final ticks = {
      for (var value = (top / 120).ceil() * 120; value <= bottom; value += 120)
        value: formatLocalTimeOfDay(context, value + 720),
    };
    final axisWidth = _axisWidth(ticks.values);
    return Semantics(
      container: true,
      label: label,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final geometry = _ChartGeometry(
            width: constraints.maxWidth,
            count: columns.length,
            padLeft: axisWidth,
          );
          return SizedBox(
            height: _height,
            child: Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: _RangePainter(
                      columns: columns,
                      top: top,
                      bottom: bottom,
                      hovered: hovered.value,
                      geometry: geometry,
                      ticks: ticks,
                    ),
                  ),
                ),
                Positioned(
                  left: geometry.padLeft,
                  right: 0,
                  top: 0,
                  bottom: 0,
                  child: Row(
                    children: [
                      for (var i = 0; i < columns.length; i++)
                        Expanded(
                          child: Semantics(
                            button: true,
                            label: columns[i].spoken,
                            excludeSemantics: true,
                            child: MouseRegion(
                              cursor: SystemMouseCursors.click,
                              onEnter: (_) => hovered.value = i,
                              onExit: (_) {
                                if (hovered.value == i) hovered.value = null;
                              },
                              child: GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () => onPick(i),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Where things stand in the chart.
class _ChartGeometry {
  _ChartGeometry({
    required this.width,
    required this.count,
    required this.padLeft,
  });

  final double width;
  final int count;

  static const padTop = 8.0;
  static const padBottom = 22.0;

  /// Room for the scale's labels.
  final double padLeft;

  /// The widest a column gets; the rest of its slot is air.
  static const maxBar = 20.0;

  double get slot => (width - padLeft) / count;
  double get bar => slot * 0.6 < maxBar ? slot * 0.6 : maxBar;
  double center(int index) => padLeft + slot * (index + 0.5);
}

class _RangePainter extends CustomPainter {
  _RangePainter({
    required this.columns,
    required this.top,
    required this.bottom,
    required this.hovered,
    required this.geometry,
    required this.ticks,
  });

  final List<NightColumn> columns;
  final int top;
  final int bottom;
  final int? hovered;
  final _ChartGeometry geometry;
  final Map<int, String> ticks;

  static const _shadeTop = Color(0xFF4338CA);
  static const _shadeBottom = Color(0xFF818CF8);

  /// The empty place's height.
  static const _holeHeight = 44.0;

  @override
  void paint(Canvas canvas, Size size) {
    final plotHeight =
        size.height - _ChartGeometry.padTop - _ChartGeometry.padBottom;
    final span = bottom - top == 0 ? 1 : bottom - top;
    double y(int value) =>
        _ChartGeometry.padTop + (value - top) / span * plotHeight;

    // The day under the pointer, lightly.
    if (hovered case final hovered?) {
      final left = geometry.padLeft + geometry.slot * hovered;
      canvas.drawRRect(
        RRect.fromLTRBR(
          left + 3,
          2,
          left + geometry.slot - 3,
          size.height,
          const Radius.circular(10),
        ),
        Paint()..color = const Color(0x124338CA),
      );
    }

    // A hairline every two hours, with its time.
    final line = Paint()..color = const Color(0x12141833);
    for (final MapEntry(key: value, value: label) in ticks.entries) {
      final lineY = y(value);
      canvas.drawLine(
        Offset(geometry.padLeft, lineY),
        Offset(size.width, lineY),
        line,
      );
      _text(
        canvas,
        label,
        NightRangeChart._tickStyle,
        Offset(geometry.padLeft - 8, lineY),
        Alignment.centerRight,
      );
    }

    for (var i = 0; i < columns.length; i++) {
      final column = columns[i];
      final x = geometry.center(i) - geometry.bar / 2;
      if (column.empty) {
        _hole(
          canvas,
          Rect.fromCenter(
            center: Offset(
              geometry.center(i),
              _ChartGeometry.padTop + plotHeight / 2,
            ),
            width: geometry.bar,
            height: _holeHeight,
          ),
        );
      } else {
        final columnTop = y(column.from!);
        final height = (y(column.to!) - columnTop).clamp(2.0, double.infinity);
        final rect = Rect.fromLTWH(x, columnTop, geometry.bar, height);
        final radius = [
          4.0,
          geometry.bar / 2,
          height / 2,
        ].reduce((a, b) => a < b ? a : b);
        final opacity = hovered == i || column.accent ? 1.0 : 0.55;
        canvas.drawRRect(
          RRect.fromRectAndRadius(rect, Radius.circular(radius)),
          Paint()
            ..shader = LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                _shadeTop.withValues(alpha: opacity),
                _shadeBottom.withValues(alpha: opacity),
              ],
            ).createShader(rect),
        );
      }

      _text(
        canvas,
        column.label,
        TextStyle(
          fontSize: 10.5,
          fontWeight: column.accent ? FontWeight.w600 : FontWeight.w400,
          color: column.accent ? AppColors.ink : AppColors.inkMuted,
        ),
        Offset(geometry.center(i), size.height - 6),
        Alignment.bottomCenter,
      );
    }
  }

  /// A day without a night: a dashed place with a plus in it.
  void _hole(Canvas canvas, Rect rect) {
    final outline = Path()
      ..addRRect(RRect.fromRectAndRadius(rect, const Radius.circular(6)));
    final dash = Paint()
      ..color = const Color(0xFFC9CBC2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    for (final metric in outline.computeMetrics()) {
      for (var at = 0.0; at < metric.length; at += 7) {
        canvas.drawPath(metric.extractPath(at, at + 4), dash);
      }
    }
    _text(
      canvas,
      '+',
      const TextStyle(fontSize: 13, height: 1, color: Color(0xFF9C9F94)),
      rect.center,
      Alignment.center,
    );
  }

  /// Paints [text] with its [anchor] point at [at].
  void _text(
    Canvas canvas,
    String text,
    TextStyle style,
    Offset at,
    Alignment anchor,
  ) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
    )..layout();
    final origin = at - anchor.alongSize(painter.size);
    painter
      ..paint(canvas, origin)
      ..dispose();
  }

  @override
  bool shouldRepaint(_RangePainter old) =>
      old.columns != columns ||
      old.top != top ||
      old.bottom != bottom ||
      old.hovered != hovered ||
      old.geometry.width != geometry.width ||
      old.geometry.padLeft != geometry.padLeft ||
      !mapEquals(old.ticks, ticks);
}
