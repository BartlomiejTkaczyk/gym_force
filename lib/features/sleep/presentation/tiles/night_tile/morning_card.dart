import 'dart:ui' as ui;

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:health_force_mockup/features/sleep/domain/entities/night.dart';
import 'package:health_force_mockup/features/sleep/domain/entities/sleep_targets.dart';
import 'package:health_force_mockup/features/sleep/domain/enums/sleep_rating.dart';
import 'package:health_force_mockup/features/sleep/presentation/formatters/sleep_formats.dart';
import 'package:health_force_mockup/features/sleep/presentation/tiles/night_tile/moon_switch.dart';
import 'package:health_force_mockup/features/sleep/presentation/tiles/night_tile/morning_sun.dart';
import 'package:health_force_mockup/features/sleep/presentation/tiles/night_tile/sky_hooks.dart';
import 'package:health_force_mockup/features/sleep/presentation/tiles/night_tile/sky_parts.dart';
import 'package:material_ui/material_ui.dart';

/// The morning: a sunrise.
///
/// In the top left corner, small, the time the user fell asleep, to be
/// corrected with a tap; in the top right one the sleep goal. In the middle
/// how long the user has slept. At the bottom the sun.
///
/// Until the morning is marked the sky is still the night's, the dawn's
/// colours only at the horizon, and the sun is half up over the card's
/// bottom edge: it is the "Wstaję" button, and the sleep counts on. Then the
/// sun rises: it lifts into the sky and grows smaller, the sky turns to day
/// and the text from light to dark. Under the sun the user can tell how the
/// night felt; once they do, the card takes the answer's colour. Until then
/// "Jeszcze śpię" takes the morning back, for a tap by mistake.
class MorningCard extends HookWidget {
  const MorningCard({
    super.key,
    required this.night,
    required this.targets,
    required this.onWake,
    required this.onStillAsleep,
    required this.onRate,
    required this.onAsleepTimePicked,
    required this.onAsleepTimeRestored,
  });

  /// The night going on, or the one that has just ended.
  final Night night;
  final SleepTargets targets;
  final VoidCallback onWake;
  final VoidCallback onStillAsleep;
  final ValueChanged<SleepRating> onRate;

  /// Called with the time of falling asleep the user picked, in minutes from
  /// midnight.
  final ValueChanged<int> onAsleepTimePicked;

  /// Called when the user goes back to the time counted from "Zaczynam sen".
  final VoidCallback onAsleepTimeRestored;

  @override
  Widget build(BuildContext context) {
    final awake = night.wokeAt != null;
    final now = useNow(awake ? null : const Duration(seconds: 20));
    final end = night.wokeAt ?? now;
    final latency = targets.latency;
    final asleepAt = night.asleepAt(latency, end: end);
    final minutes = night.sleptMinutes(latency, end: end);
    final typed = night.typedAsleepAt != null;
    final counted = night.copyWith(typedAsleepAt: null).asleepAt(latency, end: end);

    final seconds = useSkySeconds();
    final rise = useAnimationController(
      duration: const Duration(milliseconds: 1600),
      initialValue: awake ? 1 : 0,
    );
    useEffect(() {
      awake ? rise.forward() : rise.reverse();
      return null;
    }, [awake]);
    final flare = useAnimationController(duration: const Duration(milliseconds: 1550));

    void wake() {
      flare.forward(from: 0);
      onWake();
    }

    Future<void> pickAsleepTime() async {
      final picked = await showTimePicker(
        context: context,
        initialTime: TimeOfDay(hour: asleepAt.hour, minute: asleepAt.minute),
      );
      if (picked == null) return;
      onAsleepTimePicked(picked.hour * 60 + picked.minute);
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 1000),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(28)),
        border: Border.all(color: awake ? const Color(0xB3FFFFFF) : const Color(0x1AFFFFFF)),
        boxShadow: awake ? _dayShadows(night.rating) : _earlyShadows,
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(27)),
        child: AnimatedBuilder(
          animation: Listenable.merge([rise, flare]),
          builder: (context, _) {
            final elapsed = rise.value * 1.6;
            double part(double start, double duration, Curve curve) =>
                curve.transform(((elapsed - start) / duration).clamp(0.0, 1.0));
            final horizon = part(0, 1.1, skyEase);
            final lift = part(0, 1.3, const Cubic(0.25, 1.25, 0.35, 1));
            final shrink = part(0, 1.3, const Cubic(0.2, 0.8, 0.2, 1));
            final day = part(0, 1.5, const Cubic(0.4, 0, 0.2, 1));
            final glow = part(0, 1.4, const Cubic(0.2, 0.8, 0.2, 1));
            final dayText = part(0.55, 0.4, Curves.ease);
            final ink = Color.lerp(SkyColors.nightInk, SkyColors.dayInk, dayText)!;
            final soft = Color.lerp(SkyColors.nightSoft, SkyColors.daySoft, dayText)!;

            final middleTop = ui.lerpDouble(56, 30, horizon)!;
            final horizonHeight = ui.lerpDouble(82.5, 96, horizon)!;
            // Where the sun's middle is, from the card's top: on the card's
            // bottom edge while it is half up.
            final horizonTop = 16 + middleTop + 40 + (typed ? 38 : 0);
            final sunMiddle = horizonTop + 48 + 50.5 * (1 - lift);
            final flareShown = flare.isAnimating
                ? ((flare.value * 1.55 - 0.15) / 1.4).clamp(0.0, 1.0)
                : null;

            return Stack(
              children: [
                const Positioned.fill(child: CustomPaint(painter: _DaySkyPainter())),
                Positioned.fill(child: _RatingTint(rating: night.rating)),
                Positioned.fill(
                  child: IgnorePointer(
                    child: Opacity(
                      opacity: 1 - day,
                      child: const CustomPaint(painter: _EarlySkyPainter()),
                    ),
                  ),
                ),
                const Positioned.fill(child: SkyGrain()),
                // The beams and the halo lie under the text.
                Positioned(
                  left: 0,
                  right: 0,
                  top: sunMiddle - 260,
                  height: 520,
                  child: IgnorePointer(
                    child: OverflowBox(
                      minWidth: 520,
                      maxWidth: 520,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Opacity(
                            opacity: ui.lerpDouble(0.3, 1, glow)!,
                            child: Transform.scale(
                              scale: ui.lerpDouble(0.85, 1, glow)!,
                              child: SunBeams(seconds: seconds),
                            ),
                          ),
                          AnimatedBuilder(
                            animation: seconds,
                            builder: (context, child) {
                              // Up in the sky the halo breathes.
                              final breath = awake ? swing(seconds.value, 5) : 1.0;
                              return Opacity(
                                opacity: ui.lerpDouble(0.85, 0.82 + 0.18 * breath, glow)!,
                                child: Transform.scale(
                                  scale: ui.lerpDouble(0.95, 0.94 + 0.06 * breath, glow)!,
                                  child: child,
                                ),
                              );
                            },
                            child: const SunHalo(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: middleTop),
                            child: Column(
                              children: [
                                SizedBox(
                                  height: 40,
                                  child: DurationFigure(
                                    minutes: minutes,
                                    ink: ink,
                                    soft: soft,
                                    plain: true,
                                    lifted: awake,
                                  ),
                                ),
                                if (typed)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 6),
                                    child: _SkyLink(
                                      label: 'Zaśnięcie wpisane ręcznie · '
                                          'przywróć ${formatClock(counted)}',
                                      color: soft,
                                      onTap: onAsleepTimeRestored,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          Positioned(
                            left: 0,
                            top: 0,
                            child: _AsleepTime(
                              time: asleepAt,
                              ink: ink,
                              soft: soft,
                              onTap: pickAsleepTime,
                            ),
                          ),
                          Positioned(
                            right: 0,
                            top: 3.5,
                            child: Text(
                              'cel: ${formatDuration(targets.goalMinutes)} snu',
                              style: TextStyle(fontSize: 12, color: soft),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: horizonHeight,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Positioned(
                              left: 0,
                              right: 0,
                              top: -12 + 50.5 * (1 - lift),
                              child: Center(
                                child: Transform.scale(
                                  scale: ui.lerpDouble(1, 0.7, shrink)!,
                                  child: MorningSun(
                                    risen: shrink,
                                    seconds: seconds,
                                    flare: flareShown,
                                    onWake: awake ? null : wake,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SkyFold(
                        open: awake,
                        delay: const Duration(milliseconds: 450),
                        fadeInDelay: const Duration(milliseconds: 600),
                        fadeInDuration: const Duration(milliseconds: 400),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const SizedBox(height: 6),
                            SizedBox(
                              height: 28,
                              child: Row(
                                children: [
                                  Text(
                                    'Jak się spało?',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: soft,
                                    ),
                                  ),
                                  const Spacer(),
                                  if (night.rating == null)
                                    _SkyLink(
                                      label: 'Jeszcze śpię',
                                      color: soft,
                                      onTap: onStillAsleep,
                                    ),
                                ],
                              ),
                            ),
                            MoonSwitch(
                              value: night.rating,
                              onChanged: onRate,
                              ink: ink,
                              soft: soft,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// The early card's shadow, shaped like the day's so one changes into the
/// other.
const _earlyShadows = [
  BoxShadow(color: Color(0x00FFFFFF), offset: Offset(0, 1)),
  BoxShadow(color: Color(0xB312163A), offset: Offset(0, 18), blurRadius: 40, spreadRadius: -18),
  BoxShadow(color: Color(0x59F0965A), offset: Offset(0, 10), blurRadius: 24, spreadRadius: -16),
];

/// The day card's shadow, in the answer's colours once the night is rated.
List<BoxShadow> _dayShadows(SleepRating? rating) {
  final (far, near) = switch (rating) {
    null => (const Color(0x735C64BE), const Color(0x80F0965A)),
    SleepRating.bad => (
      SkyColors.missedMid.withValues(alpha: 0.55),
      SkyColors.missedLight.withValues(alpha: 0.5),
    ),
    SleepRating.normal => (
      SkyColors.noneDark.withValues(alpha: 0.5),
      SkyColors.noneMid.withValues(alpha: 0.5),
    ),
    SleepRating.good => (
      SkyColors.doneDark.withValues(alpha: 0.5),
      SkyColors.doneMid.withValues(alpha: 0.55),
    ),
  };
  return [
    const BoxShadow(color: Color(0x00FFFFFF), offset: Offset(0, 1)),
    BoxShadow(color: far, offset: const Offset(0, 18), blurRadius: 36, spreadRadius: -18),
    BoxShadow(color: near, offset: const Offset(0, 10), blurRadius: 24, spreadRadius: -16),
  ];
}

/// The time the user fell asleep, small, in the card's corner. A tap opens
/// the time picker.
class _AsleepTime extends StatelessWidget {
  const _AsleepTime({
    required this.time,
    required this.ink,
    required this.soft,
    required this.onTap,
  });

  final DateTime time;
  final Color ink;
  final Color soft;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: 'Godzina zaśnięcia',
    value: formatClock(time),
    excludeSemantics: true,
    child: MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('zaśnięcie', style: TextStyle(fontSize: 11, height: 14 / 11, color: soft)),
            Text(
              formatClock(time),
              style: TextStyle(
                fontSize: 13,
                height: 18 / 13,
                fontWeight: FontWeight.w500,
                fontFeatures: const [FontFeature.tabularFigures()],
                color: ink,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// A small way back, with an arrow: "Jeszcze śpię" or back to the counted
/// time of falling asleep.
class _SkyLink extends StatelessWidget {
  const _SkyLink({required this.label, required this.color, required this.onTap});

  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          height: 28,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 6,
            children: [
              Icon(Icons.undo_rounded, size: 14, color: color),
              Text(
                label,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: color),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// Once the night is rated, the card takes the answer's colour: a light tint
/// of its pebble, fading in.
class _RatingTint extends HookWidget {
  const _RatingTint({required this.rating});

  final SleepRating? rating;

  @override
  Widget build(BuildContext context) {
    // The tint fades out in the last answer's colours.
    final shown = useRef(rating ?? SleepRating.normal);
    if (rating case final rating?) shown.value = rating;
    const white = Color(0xFFFFFFFF);
    final (from, to) = switch (shown.value) {
      SleepRating.bad => (
        Color.lerp(white, SkyColors.missedLight, 0.42)!,
        Color.lerp(white, SkyColors.missedLight, 0.2)!,
      ),
      SleepRating.normal => (
        Color.lerp(white, SkyColors.noneLight, 0.8)!,
        Color.lerp(white, SkyColors.noneMid, 0.4)!,
      ),
      SleepRating.good => (
        Color.lerp(white, SkyColors.doneLight, 0.9)!,
        Color.lerp(white, SkyColors.doneLight, 0.45)!,
      ),
    };
    return IgnorePointer(
      child: AnimatedOpacity(
        opacity: rating != null ? 1 : 0,
        duration: const Duration(milliseconds: 600),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 600),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: const Alignment(-0.34, -0.94),
              end: const Alignment(0.34, 0.94),
              colors: [from, to],
            ),
          ),
        ),
      ),
    );
  }
}

/// The day's sky: pale blue at the top, peach below, warm around the risen
/// sun 150 px down the card.
class _DaySkyPainter extends CustomPainter {
  const _DaySkyPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas
      ..drawRect(
        rect,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFB3C4F6),
              Color(0xFFD3D3F5),
              Color(0xFFF8DFD0),
              Color(0xFFFBE5CE),
              Color(0xFFF5DAD6),
            ],
            stops: [0, 0.22, 0.48, 0.72, 1],
          ).createShader(rect),
      )
      ..drawRect(
        rect,
        Paint()
          ..shader = ui.Gradient.radial(
            Offset(size.width / 2, 150),
            240,
            const [Color(0xE6FFEEB6), Color(0x80FFDCA8), Color(0x00FFD2AC)],
            const [0, 0.42, 1],
          ),
      );
  }

  @override
  bool shouldRepaint(_DaySkyPainter old) => false;
}

/// The early sky before the morning is marked: the night's, with the dawn's
/// colours rising over it near the horizon.
class _EarlySkyPainter extends CustomPainter {
  const _EarlySkyPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas
      ..drawRect(
        rect,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [SkyColors.night800, SkyColors.night900],
          ).createShader(rect),
      )
      ..drawRect(
        rect,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0x003A3990),
              Color(0x003A3990),
              Color(0xEB3A3990),
              Color(0xFF7A4C9C),
              Color(0xFFCB769A),
              Color(0xFFF6AB8E),
              Color(0xFFFDC694),
            ],
            stops: [0, 0.4, 0.6, 0.73, 0.85, 0.94, 1],
          ).createShader(rect),
      )
      ..drawRect(
        rect,
        Paint()
          ..shader = ellipseShader(
            Offset(size.width / 2, size.height),
            size.width * 0.64,
            size.height * 0.5,
            const [Color(0xFAFFCE8A), Color(0x9EF6967E), Color(0x00BE6896)],
            const [0, 0.44, 1],
          ),
      );
  }

  @override
  bool shouldRepaint(_EarlySkyPainter old) => false;
}
