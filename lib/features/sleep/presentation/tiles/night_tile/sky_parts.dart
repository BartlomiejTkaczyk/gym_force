import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:gym_force/shared/ui/formatters/duration_format.dart';
import 'package:gym_force/shared/ui/formatters/number_format.dart';
import 'package:gym_force/shared/l10n/l10n.dart';

/// Colours of the night card.
abstract final class SkyColors {
  static const night800 = Color(0xFF1F2560);
  static const night900 = Color(0xFF12163A);

  /// The pebbles' colours, which the rating takes.
  static const noneLight = Color(0xFFE4E6EA);
  static const noneDark = Color(0xFF5B6271);
  static const doneLight = Color(0xFFC8DFCF);
  static const doneDark = Color(0xFF365C43);
  static const missedLight = Color(0xFFEE5E52);
  static const missedDark = Color(0xFF4D0A06);
}

/// The way the card's parts move: quick at first, settling softly.
const skyEase = Cubic(0.3, 0.7, 0.2, 1);

/// The radius of a round glow that reaches the corners of its square box,
/// not only its sides, as a [RadialGradient] measures it.
const cornerRadius = 0.7071;

/// A radial gradient stretched to an ellipse with radii [rx] and [ry].
Shader ellipseShader(
  Offset center,
  double rx,
  double ry,
  List<Color> colors, [
  List<double>? stops,
]) {
  final squash = Matrix4.identity()
    ..translateByDouble(center.dx, center.dy, 0, 1)
    ..scaleByDouble(1, ry / rx, 1, 1)
    ..translateByDouble(-center.dx, -center.dy, 0, 1);
  return ui.Gradient.radial(
    center,
    rx,
    colors,
    stops,
    TileMode.clamp,
    squash.storage,
  );
}

/// Shadows drawn only outside a rounded box, as CSS draws them: Flutter's
/// own also lie under the box and show through a translucent one. A change
/// of [shadows] fades from the old ones.
class OuterShadow extends StatelessWidget {
  const OuterShadow({
    super.key,
    required this.shadows,
    required this.radius,
    required this.duration,
    required this.child,
  });

  final List<BoxShadow> shadows;
  final double radius;
  final Duration duration;
  final Widget child;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder(
    tween: _ShadowsTween(end: shadows),
    duration: duration,
    builder: (context, shadows, child) => CustomPaint(
      painter: _OuterShadowPainter(shadows, radius),
      child: child,
    ),
    child: child,
  );
}

class _ShadowsTween extends Tween<List<BoxShadow>> {
  _ShadowsTween({super.end});

  @override
  List<BoxShadow> lerp(double t) =>
      BoxShadow.lerpList(begin, end, t) ?? const [];
}

class _OuterShadowPainter extends CustomPainter {
  _OuterShadowPainter(this.shadows, this.radius);

  final List<BoxShadow> shadows;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final box = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    canvas
      ..save()
      // Everything but the box itself.
      ..clipPath(
        Path()
          ..fillType = PathFillType.evenOdd
          ..addRect((Offset.zero & size).inflate(200))
          ..addRRect(box),
      );
    for (final shadow in shadows) {
      canvas.drawRRect(
        box.shift(shadow.offset).inflate(shadow.spreadRadius),
        shadow.toPaint(),
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_OuterShadowPainter old) =>
      !_sameShadows(old.shadows, shadows) || old.radius != radius;

  static bool _sameShadows(List<BoxShadow> a, List<BoxShadow> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

/// How long a night lasted, e.g. "7 h 20 min", with the numbers large and
/// the units small beside them. Without [minutes], a dash stands for each
/// number.
class DurationFigure extends StatelessWidget {
  const DurationFigure({
    super.key,
    required this.minutes,
    required this.ink,
    required this.soft,
    this.halo = const [],
    this.lifted = false,
  });

  final int? minutes;
  final Color ink;
  final Color soft;

  /// A glow under the text, for a light figure on a patchy sky.
  final List<Shadow> halo;

  /// Whether the numbers have a light edge under them, for the day sky.
  final bool lifted;

  @override
  Widget build(BuildContext context) {
    final minutes = this.minutes;
    final number = TextStyle(
      fontSize: 40,
      height: 1,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.8,
      fontFeatures: const [FontFeature.tabularFigures()],
      color: minutes == null ? soft : ink,
      shadows: [
        ...halo,
        if (lifted)
          const Shadow(color: Color(0x8CFFFFFF), offset: Offset(0, 1)),
      ],
    );
    final unit = TextStyle(
      fontSize: 15,
      height: 1,
      fontWeight: FontWeight.w500,
      color: soft,
      shadows: halo,
    );
    final l10n = context.l10n;
    Widget digits(int value) =>
        Text(formatWhole(value, l10n.localeName), style: number);
    final List<(Widget, String)> parts = minutes == null
        ? [
            (_Blank(style: number), l10n.commonHourUnit),
            (_Blank(style: number), l10n.commonMinuteUnit),
          ]
        : [
            if (minutes ~/ 60 > 0) (digits(minutes ~/ 60), l10n.commonHourUnit),
            if (minutes % 60 > 0 || minutes ~/ 60 == 0)
              (digits(minutes % 60), l10n.commonMinuteUnit),
          ];

    return Semantics(
      label: minutes == null
          ? l10n.sleepNoEntry
          : formatDurationMinutes(minutes, l10n),
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        spacing: 10,
        children: [
          for (final (value, name) in parts)
            Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              spacing: 2,
              children: [
                value,
                Text(name, style: unit),
              ],
            ),
        ],
      ),
    );
  }
}

/// A dash in place of a number not known yet, low on the line, in the
/// colour of [style].
class _Blank extends StatelessWidget {
  const _Blank({required this.style});

  final TextStyle style;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 24,
    child: Stack(
      children: [
        // Gives the dash the number's height and line.
        Text(
          '0',
          softWrap: false,
          style: style.copyWith(
            color: const Color(0x00000000),
            shadows: const [],
          ),
        ),
        Positioned(
          left: 1,
          right: 1,
          bottom: 8,
          height: 2,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: style.color,
              borderRadius: const BorderRadius.all(Radius.circular(1)),
            ),
          ),
        ),
      ],
    ),
  );
}
