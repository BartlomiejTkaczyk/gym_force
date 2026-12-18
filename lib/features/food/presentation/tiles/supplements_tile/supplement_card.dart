import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/gestures.dart' show kTouchSlop;
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/food/presentation/tiles/supplements_tile/burst.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/supplements/supplement_art.dart';
import 'package:gym_force/shared/supplements/supplement_color.dart';
import 'package:gym_force/shared/supplements/supplement_palette.dart';
import 'package:gym_force/shared/supplements/supplement_shape.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/formatters/time_format.dart';
import 'package:material_ui/material_ui.dart';

/// One supplement: its drawing over a shadow, a check in the corner, the
/// name, the dose and the reminder, or "taken" once taken. The whole card
/// is the button.
///
/// Not taken, the drawing is pale and floats gently; taken, it is in full
/// colour, turned further, with sparks around it and a glow behind the card.
/// The tap that takes it makes the drawing jump while bits in its colours
/// burst out of it; the day's last one bursts in every colour of the list.
class SupplementCard extends HookWidget {
  const SupplementCard({
    super.key,
    required this.name,
    required this.dose,
    required this.shape,
    required this.color,
    required this.reminderMinuteOfDay,
    required this.taken,
    this.floatDelay = Duration.zero,
    this.finale = false,
    this.finaleColors = const [],
    required this.onTap,
  });

  final String name;
  final String dose;
  final SupplementShape shape;
  final SupplementColor color;
  final int? reminderMinuteOfDay;
  final bool taken;

  /// When the floating starts, so the cards float out of step.
  final Duration floatDelay;

  /// Whether taking this one takes the day's last: it bursts in
  /// [finaleColors], bigger.
  final bool finale;
  final List<Color> finaleColors;
  final VoidCallback onTap;

  static const _radius = BorderRadius.all(Radius.circular(22));
  static const _spring = Cubic(0.34, 1.56, 0.64, 1);

  /// How the card's changes speed up and slow down: gently, not evenly.
  static const _ease = Cubic(0.4, 0, 0.2, 1);

  @override
  Widget build(BuildContext context) {
    final tones = color.tones;
    final pressed = useState(false);
    // Where the finger went down.
    final downAt = useRef(Offset.zero);
    final jump = useAnimationController(
      duration: const Duration(milliseconds: 650),
    );
    final burst = useState<BurstShot?>(null);
    final still = MediaQuery.disableAnimationsOf(context);

    void tap() {
      if (!taken && !still) {
        jump.forward(from: 0);
        burst.value = finale
            ? BurstShot(colors: finaleColors, count: 22, distance: 66)
            : BurstShot(
                colors: [tones.base, tones.deep, tones.light],
                count: 14,
                distance: 48,
              );
      }
      onTap();
    }

    return Semantics(
      button: true,
      toggled: taken,
      label: [name, dose].where((text) => text.isNotEmpty).join(', '),
      // Leaving out what is below takes its tap away from screen readers too.
      excludeSemantics: true,
      onTap: tap,
      // Pressed from the first touch. A tap is told from a scroll only
      // later, so going by the tap a quick one would never show.
      child: Listener(
        onPointerDown: (event) {
          downAt.value = event.position;
          pressed.value = true;
        },
        onPointerMove: (event) {
          // Too far for a tap: the screen scrolls.
          if ((event.position - downAt.value).distance > kTouchSlop) {
            pressed.value = false;
          }
        },
        onPointerUp: (_) => pressed.value = false,
        onPointerCancel: (_) => pressed.value = false,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: tap,
          child: AnimatedScale(
            scale: pressed.value ? 0.97 : 1,
            duration: const Duration(milliseconds: 300),
            curve: _ease,
            child: _DropShadow(
              shown: taken,
              color: tones.deep,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: _ease,
                constraints: const BoxConstraints(minHeight: 150),
                decoration: BoxDecoration(
                  // Taken, the glow below is the card's surface.
                  color: taken
                      ? const Color(0x00FFFFFF)
                      : const Color(0x99FFFFFF),
                  borderRadius: _radius,
                  border: Border.all(
                    color: taken
                        ? tones.base.withValues(alpha: 0.25)
                        : const Color(0x1A292B26),
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned.fill(child: _Glow(taken, tones)),
                    Positioned(top: 10, right: 10, child: _Check(taken, tones)),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(10, 12, 10, 10),
                      child: Column(
                        children: [
                          const SizedBox(height: 14),
                          Burst(
                            shot: burst.value,
                            child: _Stage(
                              shape: shape,
                              color: color,
                              taken: taken,
                              floatDelay: floatDelay,
                              jump: jump,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 14,
                              height: 1.2,
                              fontWeight: FontWeight.w600,
                              color: AppColors.ink,
                            ),
                          ),
                          if (dose.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 2),
                              child: Text(
                                dose,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.inkMuted,
                                ),
                              ),
                            ),
                          const Spacer(),
                          SizedBox(
                            height: 24,
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: taken
                                  ? _TakenChip(tones)
                                  : reminderMinuteOfDay == null
                                  ? null
                                  : _ReminderChip(reminderMinuteOfDay!),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The shadow under a taken card, in the supplement's deep colour. Drawn
/// only around the card: the card is see-through, and a shadow under it
/// would grey it.
class _DropShadow extends StatelessWidget {
  const _DropShadow({
    required this.shown,
    required this.color,
    required this.child,
  });

  final bool shown;
  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder(
    tween: Tween(end: shown ? 1.0 : 0.0),
    duration: const Duration(milliseconds: 300),
    curve: SupplementCard._ease,
    builder: (context, strength, child) => CustomPaint(
      painter: _DropShadowPainter(color.withValues(alpha: 0.67 * strength)),
      child: child,
    ),
    child: child,
  );
}

class _DropShadowPainter extends CustomPainter {
  const _DropShadowPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (color.a == 0) return;
    final shadow = BoxShadow(
      color: color,
      offset: const Offset(0, 12),
      blurRadius: 26,
      spreadRadius: -14,
    );
    final bounds = Offset.zero & size;
    final card = SupplementCard._radius.toRRect(bounds);
    canvas
      ..save()
      // Everything but the card.
      ..clipPath(
        Path()
          ..fillType = PathFillType.evenOdd
          ..addRect(bounds.inflate(64))
          ..addRRect(card),
      )
      ..drawRRect(
        card.shift(shadow.offset).inflate(shadow.spreadRadius),
        shadow.toPaint(),
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_DropShadowPainter old) => old.color != color;
}

/// The glow behind a taken supplement: its light colour from above, going
/// over into white. It comes and goes slower than the card's edge.
class _Glow extends StatelessWidget {
  const _Glow(this.taken, this.tones);

  final bool taken;
  final SupplementTones tones;

  static const _center = Alignment(0, -0.64);

  @override
  Widget build(BuildContext context) => AnimatedOpacity(
    opacity: taken ? 1 : 0,
    duration: const Duration(milliseconds: 500),
    curve: SupplementCard._ease,
    child: DecoratedBox(
      decoration: BoxDecoration(
        // Inside the card's edge, 1 px wide.
        borderRadius: const BorderRadius.all(Radius.circular(21)),
        gradient: RadialGradient(
          center: _center,
          radius: 1,
          colors: [tones.light, const Color(0xBFFFFFFF)],
          stops: const [0, 0.72],
          transform: const _Oval(center: _center, radiusX: 1.2, radiusY: 0.85),
        ),
      ),
    ),
  );
}

/// Stretches a round gradient with [center] and the radius 1 into an oval:
/// [radiusX] of its box's width and [radiusY] of its height from the centre.
class _Oval extends GradientTransform {
  const _Oval({
    required this.center,
    required this.radiusX,
    required this.radiusY,
  });

  final Alignment center;
  final double radiusX;
  final double radiusY;

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) {
    final at = center.withinRect(bounds);
    // The radius 1 is the box's shortest side.
    final scaleX = radiusX * bounds.width / bounds.shortestSide;
    final scaleY = radiusY * bounds.height / bounds.shortestSide;
    return Matrix4.diagonal3Values(scaleX, scaleY, 1)
      ..setTranslationRaw(at.dx * (1 - scaleX), at.dy * (1 - scaleY), 0);
  }
}

/// The corner: an empty circle, or a check in the supplement's colour.
class _Check extends StatelessWidget {
  const _Check(this.taken, this.tones);

  final bool taken;
  final SupplementTones tones;

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: const Duration(milliseconds: 300),
    curve: SupplementCard._ease,
    width: 24,
    height: 24,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: taken ? tones.base : const Color(0x99FFFFFF),
      border: taken
          ? null
          : Border.all(color: const Color(0x26292B26), width: 2),
    ),
    child: AnimatedScale(
      scale: taken ? 1 : 0.5,
      duration: const Duration(milliseconds: 300),
      curve: SupplementCard._spring,
      child: AnimatedOpacity(
        opacity: taken ? 1 : 0,
        duration: const Duration(milliseconds: 300),
        curve: SupplementCard._spring,
        child: const Icon(Icons.check, size: 14, color: Color(0xFFFFFFFF)),
      ),
    ),
  );
}

/// The drawing over its shadow, floating while not taken; [jump] makes it
/// jump.
class _Stage extends HookWidget {
  const _Stage({
    required this.shape,
    required this.color,
    required this.taken,
    required this.floatDelay,
    required this.jump,
  });

  final SupplementShape shape;
  final SupplementColor color;
  final bool taken;
  final Duration floatDelay;
  final Animation<double> jump;

  @override
  Widget build(BuildContext context) {
    final tones = color.tones;
    final float = useAnimationController(
      duration: const Duration(milliseconds: 3400),
    );
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    useEffect(() {
      if (taken || reduceMotion) {
        float.stop();
        float.value = 0;
        return null;
      }
      var stopped = false;
      Future.delayed(floatDelay, () {
        if (!stopped) float.repeat();
      }).ignore();
      return () {
        stopped = true;
        float.stop();
      };
    }, [taken, reduceMotion]);

    return SizedBox(
      height: 54,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          // The shadow on the table.
          Positioned(
            bottom: 0,
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                curve: SupplementCard._ease,
                width: taken ? 54 : 44,
                height: 10,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(
                    Radius.elliptical(27, 5),
                  ),
                  color: taken
                      ? tones.deep.withValues(alpha: 0.4)
                      : const Color(0x29292B26),
                ),
              ),
            ),
          ),
          AnimatedBuilder(
            animation: float,
            builder: (context, child) => Transform.translate(
              // Up by 2.2 of the drawing's 40 units and back, smoothly.
              offset: Offset(
                0,
                -2.2 * (1 - math.cos(float.value * 2 * math.pi)) / 2,
              ),
              child: child,
            ),
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: taken ? shape.tilt : shape.optionTilt),
              duration: const Duration(milliseconds: 700),
              curve: SupplementCard._spring,
              builder: (context, tilt, child) =>
                  Transform.rotate(angle: tilt * math.pi / 180, child: child),
              // The jump goes along the turned drawing.
              child: AnimatedBuilder(
                animation: jump,
                builder: (context, child) {
                  final (scale, rise) = _jumpAt(jump.value);
                  // Moved in the grown drawing, as CSS scale() translateY().
                  return Transform.translate(
                    offset: Offset(0, rise * scale),
                    child: Transform.scale(scale: scale, child: child),
                  );
                },
                child: _Pale(
                  pale: !taken,
                  child: SupplementArt(shape: shape, color: color, width: 64),
                ),
              ),
            ),
          ),
          if (taken) ..._sparks(tones.base),
        ],
      ),
    );
  }

  /// The jump at [t] of it: up and bigger, down past where it was, a
  /// little smaller, and back. Gives the scale and how far it moved down.
  static (double, double) _jumpAt(double t) {
    if (t == 0 || t == 1) return (1, 0);
    final p = Curves.easeOut.transform(t);
    double between(double from, double to, double start, double end) =>
        from + (to - from) * (p - start) / (end - start);
    return switch (p) {
      < 0.35 => (between(1, 1.25, 0, 0.35), between(0, -6, 0, 0.35)),
      < 0.7 => (between(1.25, 0.95, 0.35, 0.7), between(-6, 1, 0.35, 0.7)),
      _ => (between(0.95, 1, 0.7, 1), between(1, 0, 0.7, 1)),
    };
  }

  /// A few star sparks around a taken supplement.
  List<Widget> _sparks(Color color) => [
    for (final (x, y, size, delay) in const [
      (0.14, 0.06, 9.0, 0),
      (0.80, 0.62, 7.0, 900),
      (0.24, 0.78, 6.0, 1700),
    ])
      Positioned.fill(
        child: Align(
          alignment: Alignment(x * 2 - 1, y * 2 - 1),
          child: _Spark(color: color, size: size, delay: delay),
        ),
      ),
  ];
}

/// Not taken yet: a pale, see-through pastel of the colour. Taken, the
/// colour floods in quickly; taken back, it fades slowly.
class _Pale extends StatelessWidget {
  const _Pale({required this.pale, required this.child});

  final bool pale;
  final Widget child;

  /// At [p] of the way to pale: saturation down to 0.55, then brightness up
  /// to 1.18.
  static List<double> _matrix(double p) {
    final s = 1 - 0.45 * p;
    final b = 1 + 0.18 * p;
    final r = 0.2126 * (1 - s);
    final g = 0.7152 * (1 - s);
    final bl = 0.0722 * (1 - s);
    return <double>[
      b * (r + s), b * g, b * bl, 0, 0, //
      b * r, b * (g + s), b * bl, 0, 0, //
      b * r, b * g, b * (bl + s), 0, 0, //
      0, 0, 0, 1, 0, //
    ];
  }

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder(
    tween: Tween(end: pale ? 1.0 : 0.0),
    duration: Duration(milliseconds: pale ? 500 : 200),
    curve: SupplementCard._ease,
    builder: (context, p, child) => p == 0
        ? child!
        : Opacity(
            opacity: 1 - 0.5 * p,
            child: ColorFiltered(
              colorFilter: ColorFilter.matrix(_matrix(p)),
              child: child,
            ),
          ),
    child: child,
  );
}

/// A four-pointed star that twinkles.
class _Spark extends HookWidget {
  const _Spark({required this.color, required this.size, required this.delay});

  final Color color;
  final double size;

  /// When it first lights up, in milliseconds.
  final int delay;

  @override
  Widget build(BuildContext context) {
    final twinkle = useAnimationController(
      duration: const Duration(milliseconds: 2600),
    );
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    useEffect(() {
      if (reduceMotion) {
        twinkle.value = 0.5;
        return null;
      }
      var stopped = false;
      Future.delayed(Duration(milliseconds: delay), () {
        if (!stopped) twinkle.repeat();
      }).ignore();
      return () {
        stopped = true;
        twinkle.stop();
      };
    }, [reduceMotion]);

    return AnimatedBuilder(
      animation: twinkle,
      builder: (context, child) => Opacity(
        // 0.15 → 1 → 0.15 over one round.
        opacity: 0.15 + 0.85 * (1 - math.cos(twinkle.value * 2 * math.pi)) / 2,
        child: child,
      ),
      child: CustomPaint(size: Size.square(size), painter: _StarPainter(color)),
    );
  }
}

class _StarPainter extends CustomPainter {
  const _StarPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final u = size.width / 10;
    final star = Path()
      ..moveTo(5 * u, 0)
      ..lineTo(6 * u, 4 * u)
      ..lineTo(10 * u, 5 * u)
      ..lineTo(6 * u, 6 * u)
      ..lineTo(5 * u, 10 * u)
      ..lineTo(4 * u, 6 * u)
      ..lineTo(0, 5 * u)
      ..lineTo(4 * u, 4 * u)
      ..close();
    canvas.drawPath(star, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_StarPainter oldDelegate) => oldDelegate.color != color;
}

class _TakenChip extends StatelessWidget {
  const _TakenChip(this.tones);

  final SupplementTones tones;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: BoxDecoration(
      color: tones.light.withValues(alpha: 0.8),
      borderRadius: const BorderRadius.all(Radius.circular(999)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        Icon(Icons.check, size: 11, color: tones.deep),
        Text(
          context.l10n.foodSupplementTaken,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: tones.deep,
          ),
        ),
      ],
    ),
  );
}

class _ReminderChip extends StatelessWidget {
  const _ReminderChip(this.minuteOfDay);

  final int minuteOfDay;

  @override
  Widget build(BuildContext context) {
    final time = formatLocalTimeOfDay(context, minuteOfDay);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: const Color(0xB3FFFFFF),
        borderRadius: const BorderRadius.all(Radius.circular(999)),
        border: Border.all(color: const Color(0x1A292B26)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          const Icon(
            Icons.notifications_none,
            size: 11,
            color: AppColors.inkMuted,
          ),
          Text(
            time,
            semanticsLabel: context.l10n.foodSupplementReminder(time),
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              fontFeatures: [FontFeature.tabularFigures()],
              color: AppColors.inkMuted,
            ),
          ),
        ],
      ),
    );
  }
}
