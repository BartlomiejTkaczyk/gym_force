import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:health_force_mockup/features/sleep/domain/enums/sleep_rating.dart';
import 'package:health_force_mockup/features/sleep/presentation/tiles/night_tile/sky_hooks.dart';
import 'package:health_force_mockup/features/sleep/presentation/tiles/night_tile/sky_icons.dart';
import 'package:health_force_mockup/features/sleep/presentation/tiles/night_tile/sky_parts.dart';
import 'package:health_force_mockup/shared/day_areas/day_area.dart';
import 'package:health_force_mockup/shared/ui/pebble/pebble_look.dart';
import 'package:health_force_mockup/shared/ui/pebble/pebble_stone.dart';

/// "Jak się spało?": a switch with the night sky in it.
///
/// Once answered, a pebble slides between the three places: Źle red like
/// "Niewykonane", Normalnie pearl grey like "Nic nie trzeba robić", Dobrze
/// green like "Zrobione", with the answer's moon on it. The sky behind it
/// takes the pebble's colours, with a few stars, more, or a sky full of them
/// with an aurora and now and then a shooting star. Before an answer the
/// switch is plain glass with three small moons where the pebble would
/// stand.
class MoonSwitch extends HookWidget {
  const MoonSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    required this.ink,
    required this.soft,
  });

  final SleepRating? value;
  final ValueChanged<SleepRating> onChanged;
  final Color ink;
  final Color soft;

  static const _labels = {
    SleepRating.bad: 'Źle',
    SleepRating.normal: 'Normalnie',
    SleepRating.good: 'Dobrze',
  };

  @override
  Widget build(BuildContext context) {
    final seconds = useSkySeconds();
    final value = this.value;
    // The pebble keeps the last answer's look while it pops out.
    final shown = useRef(value ?? SleepRating.normal);
    if (value != null) shown.value = value;

    return SizedBox(
      height: 82,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          return Stack(
            children: [
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                height: 60,
                child: _Track(value: value, seconds: seconds, soft: soft, width: width),
              ),
              // The pebble slides to the answer's place.
              AnimatedPositioned(
                duration: const Duration(milliseconds: 650),
                curve: Curves.easeOutBack,
                left: 6 + (shown.value.index) * (width - 60) / 2,
                top: 6,
                child: AnimatedScale(
                  scale: value != null ? 1 : 0.4,
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOutBack,
                  child: AnimatedOpacity(
                    opacity: value != null ? 1 : 0,
                    duration: const Duration(milliseconds: 300),
                    child: _Knob(rating: shown.value),
                  ),
                ),
              ),
              Row(
                children: [
                  for (final rating in SleepRating.values)
                    Expanded(
                      child: _Option(
                        label: _labels[rating]!,
                        checked: value == rating,
                        ink: ink,
                        soft: soft,
                        onTap: () => onChanged(rating),
                      ),
                    ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

/// The switch's track: glass before an answer, the answer's sky after it.
class _Track extends StatelessWidget {
  const _Track({
    required this.value,
    required this.seconds,
    required this.soft,
    required this.width,
  });

  final SleepRating? value;
  final ValueListenable<double> seconds;
  final Color soft;
  final double width;

  static const _fade = Duration(milliseconds: 600);
  static const _radius = BorderRadius.all(Radius.circular(30));

  /// Each answer's shadow; the good night's also glows around the switch.
  /// The lists are made once, so a rebuild does not restart their fade.
  static final _shadows = <SleepRating?, List<BoxShadow>>{
    null: const [
      BoxShadow(
        color: Color(0x806E4678),
        offset: Offset(0, 8),
        blurRadius: 20,
        spreadRadius: -12,
      ),
    ],
    SleepRating.bad: [
      BoxShadow(
        color: SkyColors.missedMid.withValues(alpha: 0.85),
        offset: const Offset(0, 12),
        blurRadius: 20,
        spreadRadius: -12,
      ),
    ],
    SleepRating.normal: [
      BoxShadow(
        color: SkyColors.noneDark.withValues(alpha: 0.75),
        offset: const Offset(0, 12),
        blurRadius: 20,
        spreadRadius: -12,
      ),
    ],
    // The glow comes second, so it fades in from nothing.
    SleepRating.good: [
      BoxShadow(
        color: SkyColors.doneDark.withValues(alpha: 0.85),
        offset: const Offset(0, 12),
        blurRadius: 22,
        spreadRadius: -12,
      ),
      BoxShadow(
        color: SkyColors.doneLight.withValues(alpha: 0.6),
        blurRadius: 20,
        spreadRadius: -4,
      ),
    ],
  };

  @override
  Widget build(BuildContext context) {
    final good = value == SleepRating.good;
    return OuterShadow(
      shadows: _shadows[value]!,
      radius: 30,
      duration: _fade,
      child: ClipRRect(
        borderRadius: _radius,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const ColoredBox(color: Color(0x57FFFFFF)),
            for (final rating in SleepRating.values)
              AnimatedOpacity(
                opacity: value == rating ? 1 : 0,
                duration: _fade,
                child: CustomPaint(painter: _SkyPainter(rating)),
              ),
            AnimatedOpacity(
              opacity: good ? 0.9 : 0,
              duration: const Duration(milliseconds: 800),
              child: _Aurora(seconds: seconds, width: width),
            ),
            AnimatedOpacity(
              opacity: switch (value) {
                SleepRating.bad => 0.45,
                SleepRating.normal || SleepRating.good => 0.9,
                null => 0,
              },
              duration: _fade,
              child: const CustomPaint(painter: _StarsPainter(_fewStars)),
            ),
            AnimatedOpacity(
              opacity: value == SleepRating.normal || good ? 0.9 : 0,
              duration: _fade,
              child: const CustomPaint(painter: _StarsPainter(_moreStars)),
            ),
            AnimatedOpacity(
              opacity: good ? 1 : 0,
              duration: _fade,
              child: AnimatedBuilder(
                animation: seconds,
                builder: (context, child) => Opacity(
                  opacity: 0.45 + 0.55 * swing(seconds.value, 2.8),
                  child: child,
                ),
                child: const CustomPaint(painter: _StarsPainter(_manyStars)),
              ),
            ),
            if (good) _GoodNight(seconds: seconds, width: width),
            AnimatedOpacity(
              opacity: value == null ? 1 : 0,
              duration: const Duration(milliseconds: 300),
              child: Row(
                children: [
                  for (final mark in const [MoonMark.minus, MoonMark.none, MoonMark.plus])
                    Expanded(
                      child: Center(
                        child: MoonIcon(color: soft, strokeWidth: 1.75, mark: mark),
                      ),
                    ),
                ],
              ),
            ),
            // The glass over the sky.
            const DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: _radius,
                border: Border.fromBorderSide(BorderSide(color: Color(0x33FFFFFF))),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x33FFFFFF), Color(0x00FFFFFF)],
                  stops: [0, 0.44],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The sky of an answer: the dark red of "Niewykonane", the slate of "Nic
/// nie trzeba robić", the deep green of "Zrobione", each lit where its
/// pebble stands.
class _SkyPainter extends CustomPainter {
  const _SkyPainter(this.rating);

  final SleepRating rating;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    const begin = Alignment(-0.9, -0.42);
    const end = Alignment(0.9, 0.42);
    final (colors, stops, glowAt, glowRadii, glow) = switch (rating) {
      SleepRating.bad => (
        [
          Color.lerp(SkyColors.missedDark, SkyColors.missedMid, 0.45)!,
          SkyColors.missedDark,
          Color.lerp(SkyColors.missedDark, SkyColors.missedMid, 0.2)!,
        ],
        const [0.0, 0.62, 1.0],
        Offset(30, size.height / 2),
        const Size(110, 80),
        SkyColors.missedLight.withValues(alpha: 0.45),
      ),
      SleepRating.normal => (
        [
          SkyColors.noneDark,
          Color.lerp(SkyColors.noneDark, SkyColors.noneMid, 0.4)!,
          SkyColors.noneDark,
        ],
        const [0.0, 0.55, 1.0],
        size.center(Offset.zero),
        const Size(120, 80),
        SkyColors.noneLight.withValues(alpha: 0.4),
      ),
      SleepRating.good => (
        [
          Color.lerp(SkyColors.doneDark, const Color(0xFF000000), 0.25)!,
          SkyColors.doneDark,
          Color.lerp(SkyColors.doneDark, SkyColors.doneMid, 0.45)!,
        ],
        const [0.0, 0.5, 1.0],
        Offset(size.width - 30, size.height / 2),
        const Size(140, 100),
        SkyColors.doneLight.withValues(alpha: 0.5),
      ),
    };
    canvas
      ..drawRect(
        rect,
        Paint()
          ..shader = LinearGradient(
            begin: begin,
            end: end,
            colors: colors,
            stops: stops,
          ).createShader(rect),
      )
      ..drawRect(
        rect,
        Paint()
          ..shader = ellipseShader(
            glowAt,
            glowRadii.width,
            glowRadii.height,
            [glow, glow.withValues(alpha: 0)],
          ),
      );
  }

  @override
  bool shouldRepaint(_SkyPainter old) => old.rating != rating;
}

/// The switch's stars, [x, y, radius] in px: a few always, more on an
/// ordinary night, many on a good one.
const _fewStars = [(92.0, 14.0, 1.1), (168.0, 44.0, 1.0), (236.0, 16.0, 1.2), (288.0, 40.0, 1.0)];
const _moreStars = [
  (24.0, 12.0, 1.0), (58.0, 42.0, 1.2), (118.0, 26.0, 1.0), (142.0, 10.0, 1.3),
  (200.0, 30.0, 1.0), (258.0, 46.0, 1.1), (300.0, 14.0, 1.3),
];
const _manyStars = [
  (14.0, 34.0, 1.0), (40.0, 20.0, 1.4), (76.0, 12.0, 1.0), (100.0, 46.0, 1.2),
  (130.0, 38.0, 1.0), (160.0, 18.0, 1.5), (186.0, 48.0, 1.0), (214.0, 12.0, 1.2),
  (226.0, 38.0, 1.0), (248.0, 26.0, 1.4),
];

class _StarsPainter extends CustomPainter {
  const _StarsPainter(this.stars);

  final List<(double, double, double)> stars;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 0.3);
    for (final (x, y, r) in stars) {
      canvas.drawCircle(Offset(x, y), r * 0.8, paint);
    }
  }

  @override
  bool shouldRepaint(_StarsPainter old) => old.stars != stars;
}

/// A good night's aurora: a slanted veil in the pebble's pale green, fading
/// out at the bottom and swaying slowly.
class _Aurora extends StatelessWidget {
  const _Aurora({required this.seconds, required this.width});

  final ValueListenable<double> seconds;
  final double width;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: seconds,
    builder: (context, child) {
      final sway = swing(seconds.value, 7);
      return Opacity(
        opacity: 0.55 / 0.9 + (1 - 0.55 / 0.9) * sway,
        child: Transform.translate(offset: Offset(-10 * (1 - sway), 0), child: child),
      );
    },
    child: Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: -10,
          top: -8,
          right: 80,
          bottom: 4,
          child: Transform(
            alignment: Alignment.center,
            // Slanted by 20°.
            transform: Matrix4.skewX(-0.349),
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
              child: ShaderMask(
                blendMode: BlendMode.dstIn,
                shaderCallback: (rect) => const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x4D000000), Color(0xFF000000), Color(0x00000000)],
                ).createShader(rect),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        const Color(0x00FFFFFF),
                        SkyColors.doneLight.withValues(alpha: 0.85),
                        const Color(0x99FFFFFF),
                        const Color(0x00FFFFFF),
                      ],
                      stops: const [0, 0.26, 0.56, 1],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

/// On a good night: two sparkles glinting and a shooting star now and then.
class _GoodNight extends StatelessWidget {
  const _GoodNight({required this.seconds, required this.width});

  final ValueListenable<double> seconds;
  final double width;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: seconds,
    builder: (context, _) {
      final t = seconds.value;
      // The sparkles come in, then glint.
      final come = (t / 0.4).clamp(0.0, 1.0);
      final glint = t < 0.6 ? 1.0 : 1 - 0.55 * swing(t - 0.6, 1.6);
      // The shooting star crosses in the first 12% of every 5.5 s.
      final shot = t < 1.2 ? null : ((t - 1.2) % 5.5) / 5.5;
      double? flight;
      var shotOpacity = 0.0;
      if (shot != null && shot < 0.12) {
        flight = Curves.easeOut.transform(shot / 0.12);
        shotOpacity = shot < 0.03 ? shot / 0.03 : 1 - (shot - 0.03) / 0.09;
      }

      return Stack(
        clipBehavior: Clip.none,
        children: [
          for (final (left, top, size) in const [(64.0, 8.0, 9.0), (176.0, 38.0, 7.0)])
            Positioned(
              left: left,
              top: top,
              child: Opacity(
                opacity: come * glint,
                child: Transform.scale(
                  scale: come,
                  child: Sparkle(size: size, color: const Color(0xFFFFFFFF)),
                ),
              ),
            ),
          if (flight != null)
            Positioned(
              left: width * 0.4,
              top: 12,
              child: Opacity(
                opacity: shotOpacity.clamp(0, 1),
                child: Transform.translate(
                  offset: Offset(-70 + 134 * flight, -14 + 38 * flight),
                  child: Transform.rotate(
                    angle: 0.28,
                    child: Container(
                      width: 44,
                      height: 1.5,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(2)),
                        gradient: LinearGradient(
                          colors: [Color(0x00FFFFFF), Color(0xFFFFFFFF)],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      );
    },
  );
}

/// The pebble on the switch, with a glow of the answer's colour behind it
/// and the answer's moon on it.
class _Knob extends StatelessWidget {
  const _Knob({required this.rating});

  final SleepRating rating;

  @override
  Widget build(BuildContext context) {
    // The pebble is in the status that matches the answer.
    final (status, glow, mark) = switch (rating) {
      SleepRating.bad => (
        DayAreaStatus.missed,
        SkyColors.missedLight.withValues(alpha: 0.75),
        MoonMark.minus,
      ),
      SleepRating.normal => (
        DayAreaStatus.none,
        SkyColors.noneLight.withValues(alpha: 0.55),
        MoonMark.none,
      ),
      SleepRating.good => (
        DayAreaStatus.done,
        SkyColors.doneLight.withValues(alpha: 0.7),
        MoonMark.plus,
      ),
    };
    return SizedBox.square(
      dimension: 48,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: -4,
            top: -4,
            right: -4,
            bottom: -4,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 600),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [glow.withValues(alpha: glow.a * 0.85), glow.withValues(alpha: 0)],
                ),
              ),
            ),
          ),
          PebbleStone(status: status, size: 44),
          TweenAnimationBuilder(
            tween: ColorTween(end: PebbleLook.of(status).ink),
            duration: const Duration(milliseconds: 700),
            builder: (context, ink, _) => MoonIcon(
              color: ink ?? PebbleLook.of(status).ink,
              size: 18,
              mark: mark,
            ),
          ),
        ],
      ),
    );
  }
}

/// An answer's name, and over it its third of the switch to tap.
class _Option extends HookWidget {
  const _Option({
    required this.label,
    required this.checked,
    required this.ink,
    required this.soft,
    required this.onTap,
  });

  final String label;
  final bool checked;
  final Color ink;
  final Color soft;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hovered = useState(false);
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: checked,
      button: true,
      label: label,
      excludeSemantics: true,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => hovered.value = true,
        onExit: (_) => hovered.value = false,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.only(top: 66),
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 300),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                height: 16 / 13,
                fontWeight: FontWeight.w600,
                color: checked || hovered.value ? ink : soft,
              ),
              child: Text(label),
            ),
          ),
        ),
      ),
    );
  }
}
