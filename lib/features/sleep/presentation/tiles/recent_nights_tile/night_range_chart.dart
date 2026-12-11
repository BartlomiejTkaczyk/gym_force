import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';

/// One night in the chart: a column from [from] to [to], in minutes since
/// noon.
class NightColumn {
  const NightColumn({
    required this.label,
    required this.title,
    required this.value,
    required this.detail,
    required this.minutes,
    required this.from,
    required this.to,
    this.accent = false,
  });

  /// Under the axis, e.g. "Pt".
  final String label;

  /// In the tooltip, e.g. "noc czw. → pt.".
  final String title;

  /// The tooltip's figure, e.g. "7 h 20 min".
  final String value;

  /// Under the title, e.g. "23:30–06:50 · 92% celu".
  final String detail;
  final int minutes;
  final int from;
  final int to;

  /// Whether the column stands out, as the latest one does; the others are
  /// paler.
  final bool accent;

  NightColumn accented() => NightColumn(
    label: label,
    title: title,
    value: value,
    detail: detail,
    minutes: minutes,
    from: from,
    to: to,
    accent: true,
  );
}

/// Floating columns on a scale that runs downwards: the clock through the
/// night, evening at the top and morning at the bottom.
///
/// Hovering or tapping a column shows it in a tooltip above the chart.
class NightRangeChart extends HookWidget {
  const NightRangeChart({
    super.key,
    required this.label,
    required this.columns,
    required this.top,
    required this.bottom,
  });

  /// What the chart shows, for screen readers.
  final String label;
  final List<NightColumn> columns;

  /// The scale's ends, in minutes since noon.
  final int top;
  final int bottom;

  static const _height = 168.0;

  @override
  Widget build(BuildContext context) {
    final active = useState<int?>(null);
    final link = useMemoized(LayerLink.new);
    final tooltip = useMemoized(OverlayPortalController.new);

    return Semantics(
      label: label,
      value: [
        for (final column in columns)
          '${column.title}: ${column.value}, ${column.detail}',
      ].join('; '),
      excludeSemantics: true,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final geometry = _ChartGeometry(width: width, count: columns.length);

          void show(Offset position) {
            active.value = geometry.slotAt(position.dx);
            tooltip.show();
          }

          void hide() {
            active.value = null;
            tooltip.hide();
          }

          final shown = active.value;
          return TapRegion(
            onTapOutside: (_) => hide(),
            child: MouseRegion(
              onHover: (event) => show(event.localPosition),
              onExit: (_) => hide(),
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapDown: (details) => show(details.localPosition),
                onHorizontalDragUpdate: (details) => show(details.localPosition),
                child: CompositedTransformTarget(
                  link: link,
                  child: OverlayPortal(
                    controller: tooltip,
                    overlayChildBuilder: (context) => shown == null
                        ? const SizedBox.shrink()
                        : Align(
                            alignment: Alignment.topLeft,
                            child: CompositedTransformFollower(
                              link: link,
                              showWhenUnlinked: false,
                              targetAnchor: Alignment.topLeft,
                              followerAnchor: Alignment.bottomCenter,
                              offset: Offset(geometry.tooltipLeft(shown), -8),
                              child: IgnorePointer(child: _Tooltip(column: columns[shown])),
                            ),
                          ),
                    child: CustomPaint(
                      size: Size(width, _height),
                      painter: _RangePainter(
                        columns: columns,
                        top: top,
                        bottom: bottom,
                        active: shown,
                        geometry: geometry,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Where things stand in the chart.
class _ChartGeometry {
  _ChartGeometry({required this.width, required this.count});

  final double width;
  final int count;

  static const padTop = 8.0;
  static const padBottom = 22.0;

  /// Room for the scale's labels.
  static const padLeft = 38.0;

  /// The widest a column gets; the rest of its slot is air.
  static const maxBar = 20.0;

  double get slot => (width - padLeft) / count;
  double get bar => slot * 0.6 < maxBar ? slot * 0.6 : maxBar;
  double center(int index) => padLeft + slot * (index + 0.5);

  /// The column under [dx]; the whole slot counts, not only the column.
  int slotAt(double dx) => ((dx - padLeft) / slot).floor().clamp(0, count - 1);

  /// The tooltip's middle, kept 80 px from the chart's sides.
  double tooltipLeft(int index) =>
      center(index).clamp(80, width - 80 < 80 ? 80 : width - 80);
}

class _RangePainter extends CustomPainter {
  _RangePainter({
    required this.columns,
    required this.top,
    required this.bottom,
    required this.active,
    required this.geometry,
  });

  final List<NightColumn> columns;
  final int top;
  final int bottom;
  final int? active;
  final _ChartGeometry geometry;

  static const _shadeTop = Color(0xFF4338CA);
  static const _shadeBottom = Color(0xFF818CF8);

  @override
  void paint(Canvas canvas, Size size) {
    final plotHeight =
        size.height - _ChartGeometry.padTop - _ChartGeometry.padBottom;
    final span = bottom - top == 0 ? 1 : bottom - top;
    double y(int value) => _ChartGeometry.padTop + (value - top) / span * plotHeight;

    // A hairline every two hours, with its time.
    final line = Paint()..color = const Color(0x12141833);
    for (var value = (top / 120).ceil() * 120; value <= bottom; value += 120) {
      final lineY = y(value);
      canvas.drawLine(
        Offset(_ChartGeometry.padLeft, lineY),
        Offset(size.width, lineY),
        line,
      );
      final hour = ((value / 60 + 12) % 24).floor().toString().padLeft(2, '0');
      _text(
        canvas,
        '$hour:00',
        const TextStyle(
          fontSize: 10.5,
          color: AppColors.inkMuted,
          fontFeatures: [FontFeature.tabularFigures()],
        ),
        Offset(_ChartGeometry.padLeft - 8, lineY),
        Alignment.centerRight,
      );
    }

    for (var i = 0; i < columns.length; i++) {
      final column = columns[i];
      final x = geometry.center(i) - geometry.bar / 2;
      final columnTop = y(column.from);
      final height = (y(column.to) - columnTop).clamp(2.0, double.infinity);
      final rect = Rect.fromLTWH(x, columnTop, geometry.bar, height);
      final radius = [4.0, geometry.bar / 2, height / 2].reduce((a, b) => a < b ? a : b);
      final opacity = active != null
          ? (active == i ? 1.0 : 0.3)
          : (column.accent ? 1.0 : 0.55);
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

  /// Paints [text] with its [anchor] point at [at].
  void _text(Canvas canvas, String text, TextStyle style, Offset at, Alignment anchor) {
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
      old.active != active ||
      old.geometry.width != geometry.width;
}

class _Tooltip extends StatelessWidget {
  const _Tooltip({required this.column});

  final NightColumn column;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: const BoxDecoration(
      color: AppColors.night900,
      borderRadius: BorderRadius.all(Radius.circular(12)),
      boxShadow: [
        BoxShadow(color: Color(0x1A000000), offset: Offset(0, 10), blurRadius: 15, spreadRadius: -3),
        BoxShadow(color: Color(0x1A000000), offset: Offset(0, 4), blurRadius: 6, spreadRadius: -4),
      ],
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          column.value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFFFFFFFF),
          ),
        ),
        Text(column.title, style: const TextStyle(fontSize: 11, color: Color(0xB3FFFFFF))),
        Text(column.detail, style: const TextStyle(fontSize: 11, color: Color(0xB3FFFFFF))),
      ],
    ),
  );
}
