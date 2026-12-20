import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/chart/chart_paint.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// What a chart shows at one width: the drawing, where a finger stops on
/// it and the readout of the active stop.
class ChartView {
  const ChartView({
    required this.stops,
    required this.painter,
    this.tip,
    this.tipWidth = 176,
    this.spoken,
  });

  /// The x of each stop, left to right.
  final List<double> stops;
  final CustomPainter painter;

  /// The readout of the active stop; null when none is active.
  final Widget? tip;
  final double tipWidth;

  /// The active stop's values for screen readers.
  final String? spoken;
}

/// The box of a chart: takes the finger, holds the drawing and the readout
/// over it.
///
/// Running a finger along the chart makes the stop nearest to it the active
/// one; a tap elsewhere lets go. The chart draws itself when it first
/// shows: [builder] gets the milliseconds since then, up to [drawMs].
class ChartBox extends HookWidget {
  const ChartBox({
    super.key,
    required this.height,
    required this.label,
    required this.drawMs,
    required this.builder,
  });

  final double height;

  /// Names the chart for screen readers, e.g. "Waga".
  final String label;

  /// How long the whole chart takes to draw itself.
  final double drawMs;
  final ChartView Function(double width, int? active, double elapsedMs) builder;

  @override
  Widget build(BuildContext context) {
    final active = useState<int?>(null);
    final still = MediaQuery.disableAnimationsOf(context);
    final controller = useAnimationController(
      duration: Duration(milliseconds: drawMs.round()),
    );
    useEffect(() {
      still ? controller.value = 1 : controller.forward();
      return null;
    }, [still]);
    final elapsedMs = useAnimation(controller) * drawMs;

    // The readout is drawn over the whole screen, so the card's rounded
    // edge does not cut it.
    final link = useMemoized(LayerLink.new);
    final portal = useMemoized(OverlayPortalController.new);

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final shown = active.value;
        final view = builder(width, shown, elapsedMs);
        final stops = view.stops;
        final at = shown != null && shown < stops.length ? shown : null;

        void pick(Offset position) {
          if (stops.isEmpty) return;
          var best = 0;
          for (var index = 1; index < stops.length; index++) {
            if ((stops[index] - position.dx).abs() <
                (stops[best] - position.dx).abs()) {
              best = index;
            }
          }
          active.value = best;
          portal.show();
        }

        void letGo() {
          active.value = null;
          portal.hide();
        }

        final tip = view.tip;
        final tipWidth = view.tipWidth.clamp(0.0, width);

        return TapRegion(
          onTapOutside: (_) => letGo(),
          child: Semantics(
            label: context.l10n.kpiChartSemanticLabel(label),
            value: view.spoken,
            liveRegion: true,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              dragStartBehavior: DragStartBehavior.down,
              onTapDown: (details) => pick(details.localPosition),
              onHorizontalDragStart: (details) => pick(details.localPosition),
              onHorizontalDragUpdate: (details) => pick(details.localPosition),
              child: CompositedTransformTarget(
                link: link,
                child: SizedBox(
                  height: height,
                  child: OverlayPortal(
                    controller: portal,
                    overlayChildBuilder: (context) {
                      if (tip == null || at == null) {
                        return const SizedBox.shrink();
                      }
                      // Above the plot, kept inside the chart's width.
                      final left = (stops[at] - tipWidth / 2).clamp(
                        0.0,
                        width - tipWidth,
                      );
                      return Positioned(
                        left: 0,
                        top: 0,
                        child: TweenAnimationBuilder<double>(
                          tween: Tween(end: left),
                          duration: const Duration(milliseconds: 160),
                          curve: const Cubic(0.2, 0.8, 0.2, 1),
                          builder: (context, glided, child) =>
                              CompositedTransformFollower(
                                link: link,
                                showWhenUnlinked: false,
                                followerAnchor: Alignment.bottomLeft,
                                offset: Offset(glided, 10),
                                child: child,
                              ),
                          child: IgnorePointer(
                            child: ExcludeSemantics(
                              child: SizedBox(width: tipWidth, child: tip),
                            ),
                          ),
                        ),
                      );
                    },
                    child: ExcludeSemantics(
                      child: RepaintBoundary(
                        child: CustomPaint(
                          size: Size(width, height),
                          painter: view.painter,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// The readout over a chart: a small white card with [children] one under
/// another.
class ChartTip extends StatelessWidget {
  const ChartTip({super.key, required this.children});

  final List<Widget> children;

  /// A big value at the top of a readout, e.g. "71,3 kg".
  static const leadStyle = TextStyle(
    fontSize: 16,
    height: 1.2,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.16,
    color: AppColors.ink,
  );

  /// The day a readout is about.
  static const titleStyle = TextStyle(
    fontSize: 11,
    height: 1.3,
    color: AppColors.inkMuted,
  );

  /// A line of small print in a readout.
  static const subStyle = TextStyle(
    fontSize: 11.5,
    height: 1.3,
    fontFeatures: [FontFeature.tabularFigures()],
    color: AppColors.inkMuted,
  );

  static const _radius = BorderRadius.all(Radius.circular(14));

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      borderRadius: _radius,
      boxShadow: [
        BoxShadow(
          color: Color(0x73343828),
          offset: Offset(0, 14),
          blurRadius: 28,
          spreadRadius: -12,
        ),
      ],
    ),
    // What is under the readout is blurred, so it does not read through.
    child: ClipRRect(
      borderRadius: _radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          padding: const EdgeInsets.fromLTRB(11, 8, 11, 9),
          decoration: BoxDecoration(
            color: const Color(0xF2FFFFFF),
            borderRadius: _radius,
            border: Border.all(color: const Color(0x0F292B26)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 3,
            children: children,
          ),
        ),
      ),
    ),
  );
}

/// A row of a readout: a short stroke of the series' [color], its [name]
/// and its [value].
class ChartTipRow extends StatelessWidget {
  const ChartTipRow({
    super.key,
    required this.color,
    required this.name,
    required this.value,
    this.dimmed = false,
  });

  final Color color;
  final String name;
  final String value;

  /// Whether another series is brought forward.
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

/// How long a chart with lines starting up to [lastStartMs] after it
/// showed takes to draw itself.
double chartDrawTime(double lastStartMs) =>
    lastStartMs + chartDrawMs + chartPopMs;
