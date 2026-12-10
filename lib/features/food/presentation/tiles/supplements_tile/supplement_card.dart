import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:health_force_mockup/shared/supplements/supplement_art.dart';
import 'package:health_force_mockup/shared/supplements/supplement_color.dart';
import 'package:health_force_mockup/shared/supplements/supplement_palette.dart';
import 'package:health_force_mockup/shared/supplements/supplement_shape.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:health_force_mockup/shared/ui/formatters/time_format.dart';
import 'package:material_ui/material_ui.dart';

/// One supplement: its drawing over a shadow, a check in the corner, the
/// name, the dose and the reminder, or "wzięte" once taken. The whole card
/// is the button.
///
/// Not taken, the drawing is pale and floats gently; taken, it is in full
/// colour, turned further, with sparks around it and a glow behind the card.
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
  final VoidCallback onTap;

  static const _radius = BorderRadius.all(Radius.circular(22));
  static const _spring = Cubic(0.34, 1.56, 0.64, 1);

  @override
  Widget build(BuildContext context) {
    final tones = color.tones;
    final pressed = useState(false);

    return Semantics(
      button: true,
      toggled: taken,
      label: [name, dose].where((text) => text.isNotEmpty).join(', '),
      // Leaving out what is below takes its tap away from screen readers too.
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => pressed.value = true,
        onTapUp: (_) => pressed.value = false,
        onTapCancel: () => pressed.value = false,
        onTap: onTap,
        child: AnimatedScale(
          scale: pressed.value ? 0.97 : 1,
          duration: const Duration(milliseconds: 150),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            constraints: const BoxConstraints(minHeight: 150),
            decoration: BoxDecoration(
              color: taken ? null : const Color(0x99FFFFFF),
              gradient: taken
                  ? RadialGradient(
                      center: const Alignment(0, -0.64),
                      radius: 1.1,
                      colors: [tones.light, const Color(0xBFFFFFFF)],
                      stops: const [0, 0.72],
                    )
                  : null,
              borderRadius: _radius,
              border: Border.all(
                color: taken
                    ? tones.base.withValues(alpha: 0.25)
                    : const Color(0x1A292B26),
              ),
              boxShadow: taken
                  ? [
                      BoxShadow(
                        color: tones.deep.withValues(alpha: 0.67),
                        offset: const Offset(0, 12),
                        blurRadius: 26,
                        spreadRadius: -14,
                      ),
                    ]
                  : null,
            ),
            child: Stack(
              children: [
                Positioned(top: 10, right: 10, child: _Check(taken, tones)),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 12, 10, 10),
                  child: Column(
                    children: [
                      const SizedBox(height: 14),
                      _Stage(
                        shape: shape,
                        color: color,
                        taken: taken,
                        floatDelay: floatDelay,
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
    );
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
        child: const Icon(Icons.check, size: 14, color: Color(0xFFFFFFFF)),
      ),
    ),
  );
}

/// The drawing over its shadow, floating while not taken.
class _Stage extends HookWidget {
  const _Stage({
    required this.shape,
    required this.color,
    required this.taken,
    required this.floatDelay,
  });

  final SupplementShape shape;
  final SupplementColor color;
  final bool taken;
  final Duration floatDelay;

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
              child: _Pale(
                pale: !taken,
                child: SupplementArt(shape: shape, color: color, width: 64),
              ),
            ),
          ),
          if (taken) ..._sparks(tones.base),
        ],
      ),
    );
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

/// Not taken yet: a pale, see-through pastel of the colour.
class _Pale extends StatelessWidget {
  const _Pale({required this.pale, required this.child});

  final bool pale;
  final Widget child;

  /// Saturation 0.55, then brightness 1.18.
  static final _matrix = () {
    const s = 0.55;
    const b = 1.18;
    const r = 0.2126 * (1 - s);
    const g = 0.7152 * (1 - s);
    const bl = 0.0722 * (1 - s);
    return <double>[
      b * (r + s), b * g, b * bl, 0, 0, //
      b * r, b * (g + s), b * bl, 0, 0, //
      b * r, b * g, b * (bl + s), 0, 0, //
      0, 0, 0, 1, 0, //
    ];
  }();

  @override
  Widget build(BuildContext context) => AnimatedOpacity(
    duration: Duration(milliseconds: pale ? 500 : 200),
    opacity: pale ? 0.5 : 1,
    child: pale
        ? ColorFiltered(colorFilter: ColorFilter.matrix(_matrix), child: child)
        : child,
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
          'wzięte',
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
  Widget build(BuildContext context) => Container(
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
          formatMinuteOfDay(minuteOfDay),
          semanticsLabel: 'przypomnienie o ${formatMinuteOfDay(minuteOfDay)}',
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
