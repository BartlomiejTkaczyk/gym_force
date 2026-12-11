import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:health_force_mockup/features/sleep/domain/entities/sleep_targets.dart';
import 'package:health_force_mockup/features/sleep/presentation/formatters/sleep_formats.dart';
import 'package:health_force_mockup/features/sleep/presentation/tiles/night_tile/moon_orbit.dart';
import 'package:health_force_mockup/features/sleep/presentation/tiles/night_tile/night_stars.dart';
import 'package:health_force_mockup/features/sleep/presentation/tiles/night_tile/real_moon.dart';
import 'package:health_force_mockup/features/sleep/presentation/tiles/night_tile/sky_hooks.dart';
import 'package:health_force_mockup/features/sleep/presentation/tiles/night_tile/sky_icons.dart';
import 'package:health_force_mockup/features/sleep/presentation/tiles/night_tile/sky_parts.dart';

/// The evening: the night sky with the moon alone in the middle of it and
/// "Zaczynam sen".
///
/// Once started ([startedAt]), the sky darkens towards its edges and the
/// time before falling asleep counts down under the moon, drawn around it as
/// an orbit. At the bottom: when the user falls asleep, "Anuluj" and until
/// when to sleep for the goal. When the count is over the figure is how long
/// the user has slept.
///
/// The press is one moment: the button draws in to a spark that flies up to
/// the moon, the moon flares and sends out rings of light and the counter's
/// digits come up one by one. It plays only when pressed here: a card that
/// opens on an evening already started shows the counter at once.
class EveningCard extends HookWidget {
  const EveningCard({
    super.key,
    required this.startedAt,
    required this.targets,
    required this.onStart,
    required this.onCancel,
  });

  /// When "Zaczynam sen" was pressed; null before that.
  final DateTime? startedAt;
  final SleepTargets targets;
  final VoidCallback onStart;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final startedAt = this.startedAt;
    final sleeping = startedAt != null;
    final seconds = useSkySeconds();
    final now = useNow(sleeping ? const Duration(seconds: 1) : null);
    // At its end until the start is pressed here.
    final burst = useAnimationController(duration: _Burst.length, initialValue: 1);

    final latency = targets.latency;
    final asleepAt = (startedAt ?? now).add(latency);
    var left = sleeping ? asleepAt.difference(now) : latency;
    // Never more than the whole time: the clock may be a moment behind the tap.
    if (left > latency) left = latency;
    final asleep = left <= Duration.zero;
    final passed = asleep ? 1.0 : 1 - left.inMilliseconds / latency.inMilliseconds;

    void start() {
      burst.forward(from: 0);
      onStart();
    }

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(28)),
        border: Border.all(color: const Color(0x1AFFFFFF)),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [SkyColors.night800, SkyColors.night900],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0xB312163A),
            offset: Offset(0, 18),
            blurRadius: 40,
            spreadRadius: -18,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(27)),
        child: Stack(
          children: [
            Positioned.fill(child: StarField(seconds: seconds)),
            // Once started the sky darkens away from the moon.
            Positioned.fill(
              child: IgnorePointer(
                child: AnimatedOpacity(
                  opacity: sleeping ? 1 : 0,
                  duration: const Duration(milliseconds: 900),
                  child: const CustomPaint(painter: _DuskPainter()),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _Header(goalMinutes: targets.goalMinutes),
                  const SizedBox(height: 4),
                  AnimatedContainer(
                    height: sleeping ? 120 : 92,
                    duration: const Duration(milliseconds: 670),
                    curve: const Interval(0.18, 1, curve: skyEase),
                    child: _Sky(
                      sleeping: sleeping,
                      passed: passed,
                      seconds: seconds,
                      burst: burst,
                    ),
                  ),
                  SkyFold(
                    open: !sleeping,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: _StartButton(burst: burst, onPressed: start),
                    ),
                  ),
                  SkyFold(
                    open: sleeping,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: _Counter(
                        asleep: asleep,
                        left: left,
                        sleptMinutes: now.difference(asleepAt).inMinutes,
                        asleepAt: asleepAt,
                        wakeAt: asleepAt.add(targets.goal),
                        burst: burst,
                        onCancel: onCancel,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The moment of the start, in seconds from the press.
abstract final class _Burst {
  static const length = Duration(milliseconds: 2200);

  /// Seconds since the press; at the end once it is over.
  static double secondsOf(Animation<double> burst) =>
      burst.value * length.inMilliseconds / 1000;

  /// How far a part of the moment that starts at [start] and lasts
  /// [duration] seconds has gone, 0…1, eased by [curve].
  static double progress(
    double seconds,
    double start,
    double duration, [
    Curve curve = Curves.linear,
  ]) => curve.transform(((seconds - start) / duration).clamp(0.0, 1.0));
}

class _Header extends StatelessWidget {
  const _Header({required this.goalMinutes});

  final int goalMinutes;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.baseline,
    textBaseline: TextBaseline.alphabetic,
    children: [
      const Expanded(
        child: Text(
          'Dziś wieczorem',
          style: TextStyle(
            fontSize: 15,
            height: 1.5,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.2,
            color: SkyColors.nightInk,
          ),
        ),
      ),
      Text(
        'cel: ${formatDuration(goalMinutes)} snu',
        style: const TextStyle(fontSize: 12, height: 1.5, color: SkyColors.nightSoft),
      ),
    ],
  );
}

/// The sky with the moon in the middle, its halo, the stars around it and,
/// once started, the orbit.
class _Sky extends StatelessWidget {
  const _Sky({
    required this.sleeping,
    required this.passed,
    required this.seconds,
    required this.burst,
  });

  final bool sleeping;
  final double passed;
  final ValueListenable<double> seconds;
  final Animation<double> burst;

  @override
  Widget build(BuildContext context) => Stack(
    alignment: Alignment.center,
    clipBehavior: Clip.none,
    children: [
      Positioned.fill(child: EveningStars(seconds: seconds)),
      AnimatedBuilder(
        animation: Listenable.merge([seconds, burst]),
        builder: (context, _) {
          final t = _Burst.secondsOf(burst);
          // While the user falls asleep the light breathes.
          final breath = sleeping ? swing(seconds.value, 4) : 1.0;
          var opacity = sleeping ? 0.6 + 0.4 * breath : 0.8;
          var scale = sleeping ? 0.85 + 0.15 * breath : 1.0;
          // On the start it bursts.
          final flare = _Burst.progress(t, 0.42, 1, skyEase);
          if (flare > 0 && flare < 1) {
            final peak = flare < 0.3 ? flare / 0.3 : 1 - (flare - 0.3) / 0.7;
            opacity = opacity + (1 - opacity) * peak;
            scale = scale + 0.5 * peak;
          }
          return Opacity(
            opacity: opacity.clamp(0, 1),
            child: Transform.scale(scale: scale, child: const _MoonHalo()),
          );
        },
      ),
      AnimatedBuilder(
        animation: burst,
        builder: (context, _) => _BurstLights(seconds: _Burst.secondsOf(burst)),
      ),
      AnimatedOpacity(
        opacity: sleeping ? 1 : 0,
        duration: const Duration(milliseconds: 300),
        child: AnimatedBuilder(
          animation: burst,
          builder: (context, child) {
            final t = _Burst.secondsOf(burst);
            final shown = _Burst.progress(t, 0.5, 0.8, const Cubic(0.2, 0.8, 0.2, 1));
            return Opacity(
              opacity: shown,
              child: Transform.scale(scale: 0.76 + 0.24 * shown, child: child),
            );
          },
          child: MoonOrbit(passed: passed),
        ),
      ),
      AnimatedBuilder(
        animation: burst,
        builder: (context, child) {
          final t = _Burst.secondsOf(burst);
          final swell = _Burst.progress(t, 0.42, 1, skyEase);
          final peak = swell <= 0 || swell >= 1
              ? 0.0
              : swell < 0.28
              ? swell / 0.28
              : 1 - (swell - 0.28) / 0.72;
          final light = 1 + 0.22 * peak;
          return Transform.scale(
            scale: 1 + 0.08 * peak,
            child: ColorFiltered(
              colorFilter: ColorFilter.matrix([
                light, 0, 0, 0, 0, //
                0, light, 0, 0, 0, //
                0, 0, light, 0, 0, //
                0, 0, 0, 1, 0, //
              ]),
              child: child,
            ),
          );
        },
        child: const RealMoon(size: 76),
      ),
    ],
  );
}

/// The moon's light in the sky around it.
class _MoonHalo extends StatelessWidget {
  const _MoonHalo();

  @override
  Widget build(BuildContext context) => const SizedBox.square(
    dimension: 172,
    child: DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          radius: cornerRadius,
          colors: [
            Color(0x4DE6EAFF),
            Color(0x24C8D0FF),
            Color(0x0DB0BAFF),
            Color(0x00B0BAFF),
          ],
          stops: [0, 0.27, 0.44, 0.62],
        ),
      ),
    ),
  );
}

/// The spark that flies up from the button to the moon and the two rings of
/// light the moon sends out, at [seconds] after the press.
class _BurstLights extends StatelessWidget {
  const _BurstLights({required this.seconds});

  final double seconds;

  static const _ringEase = Cubic(0.2, 0.6, 0.3, 1);

  @override
  Widget build(BuildContext context) {
    final spark = seconds >= 0.04 && seconds < 0.46
        ? _Burst.progress(seconds, 0.04, 0.42, const Cubic(0.5, 0, 0.9, 0.6))
        : null;
    final firstRing = seconds >= 0.44 && seconds < 1.54
        ? _Burst.progress(seconds, 0.44, 1.1, _ringEase)
        : null;
    final secondRing = seconds >= 0.62 && seconds < 2.12
        ? _Burst.progress(seconds, 0.62, 1.5, _ringEase)
        : null;

    return IgnorePointer(
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          if (spark != null)
            Transform.translate(
              // From the button, 86 px below the moon's middle, up into it.
              offset: Offset(0, 13 + 86 * (1 - spark)),
              child: Opacity(
                opacity: (spark / 0.22).clamp(0, 1),
                child: Transform.scale(
                  scaleY: 0.3 + 0.7 * (spark / 0.22).clamp(0, 1),
                  alignment: Alignment.topCenter,
                  child: const _Spark(),
                ),
              ),
            ),
          for (final ring in [?firstRing, ?secondRing])
            Opacity(
              opacity: 0.9 * (1 - ring),
              child: Transform.scale(scale: 1 + 1.5 * ring, child: const _Ring()),
            ),
        ],
      ),
    );
  }
}

class _Spark extends StatelessWidget {
  const _Spark();

  @override
  Widget build(BuildContext context) => Container(
    width: 6,
    height: 32,
    decoration: const BoxDecoration(
      borderRadius: BorderRadius.all(Radius.circular(3)),
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFFFFFFF), Color(0xFFFFFFFF), Color(0xB3D6DEFF), Color(0x00AAB6FF)],
        stops: [0, 0.14, 0.34, 1],
      ),
      boxShadow: [BoxShadow(color: Color(0xF2DEE5FF), blurRadius: 12)],
    ),
  );
}

class _Ring extends StatelessWidget {
  const _Ring();

  @override
  Widget build(BuildContext context) => ImageFiltered(
    imageFilter: ImageFilter.blur(sigmaX: 0.6, sigmaY: 0.6),
    child: Container(
      width: 76,
      height: 76,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xCCE8ECFF), width: 1.5),
      ),
    ),
  );
}

/// "Zaczynam sen": white on the night sky. On the press it draws in and
/// blurs while its fold closes.
class _StartButton extends HookWidget {
  const _StartButton({required this.burst, required this.onPressed});

  final Animation<double> burst;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final pressed = useState(false);
    return Semantics(
      button: true,
      child: GestureDetector(
        onTapDown: (_) => pressed.value = true,
        onTapCancel: () => pressed.value = false,
        onTapUp: (_) => pressed.value = false,
        onTap: onPressed,
        child: AnimatedBuilder(
          animation: burst,
          builder: (context, child) {
            final t = _Burst.secondsOf(burst);
            final away = t < 0.3 ? _Burst.progress(t, 0, 0.3, const Cubic(0.5, 0, 0.8, 0.3)) : 0.0;
            return ImageFiltered(
              enabled: away > 0,
              imageFilter: ImageFilter.blur(sigmaX: 4 * away, sigmaY: 4 * away),
              child: Transform.scale(
                scaleX: 1 - 0.55 * away,
                scaleY: 1 - 0.7 * away,
                child: child,
              ),
            );
          },
          child: AnimatedScale(
            scale: pressed.value ? 0.98 : 1,
            duration: const Duration(milliseconds: 150),
            child: Container(
              height: 48,
              decoration: const BoxDecoration(
                color: Color(0xFFFFFFFF),
                borderRadius: BorderRadius.all(Radius.circular(16)),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x80000000),
                    offset: Offset(0, 10),
                    blurRadius: 24,
                    spreadRadius: -12,
                  ),
                ],
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 8,
                children: [
                  MoonIcon(color: SkyColors.night900, size: 18, strokeWidth: 2.25),
                  Text(
                    'Zaczynam sen',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: SkyColors.night900,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Under the moon once started: the time left before falling asleep, then
/// how long the user has slept, and what lies ahead.
class _Counter extends StatelessWidget {
  const _Counter({
    required this.asleep,
    required this.left,
    required this.sleptMinutes,
    required this.asleepAt,
    required this.wakeAt,
    required this.burst,
    required this.onCancel,
  });

  final bool asleep;
  final Duration left;
  final int sleptMinutes;
  final DateTime asleepAt;
  final DateTime wakeAt;
  final Animation<double> burst;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      if (asleep)
        DurationFigure(
          minutes: sleptMinutes,
          ink: SkyColors.nightInk,
          soft: SkyColors.nightSoft,
        )
      else
        _Countdown(left: left, burst: burst),
      const SizedBox(height: 6),
      _Step(
        index: 0,
        burst: burst,
        child: Text(
          asleep ? 'tyle już śpisz' : 'czas przed zaśnięciem',
          style: const TextStyle(
            fontSize: 13,
            height: 1.5,
            fontWeight: FontWeight.w500,
            color: SkyColors.nightSoft,
          ),
        ),
      ),
      const SizedBox(height: 21),
      Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: _Step(
              index: 1,
              burst: burst,
              child: _AheadTime(
                name: asleep ? 'śpisz od' : 'zaśniesz ok.',
                time: asleepAt,
              ),
            ),
          ),
          _Step(index: 2, burst: burst, child: _CancelChip(onPressed: onCancel)),
          Expanded(
            child: _Step(
              index: 3,
              burst: burst,
              child: _AheadTime(name: 'śpij do', time: wakeAt, end: true),
            ),
          ),
        ],
      ),
    ],
  );
}

/// The evening's counter, e.g. "14:57". Each character stands in a box of its
/// own, so the numbers stand still as they tick, and on the start comes up
/// one by one.
class _Countdown extends StatelessWidget {
  const _Countdown({required this.left, required this.burst});

  final Duration left;
  final Animation<double> burst;

  static const _style = TextStyle(
    fontSize: 46,
    height: 1,
    fontStyle: FontStyle.italic,
    fontWeight: FontWeight.w300,
    color: SkyColors.nightInk,
  );

  @override
  Widget build(BuildContext context) {
    final seconds = (left.inMilliseconds / 1000).ceil();
    final text = formatStopwatch(Duration(seconds: seconds));
    return Semantics(
      label: '${(seconds / 60).ceil()} min',
      excludeSemantics: true,
      child: AnimatedBuilder(
        animation: burst,
        builder: (context, _) {
          final t = _Burst.secondsOf(burst);
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < text.length; i++)
                _CountChar(
                  char: text[i],
                  shown: _Burst.progress(
                    t,
                    0.56 + i * 0.065,
                    0.6,
                    const Cubic(0.2, 0.9, 0.3, 1.15),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _CountChar extends StatelessWidget {
  const _CountChar({required this.char, required this.shown});

  final String char;

  /// How far the character has come up, 0…1.
  final double shown;

  @override
  Widget build(BuildContext context) {
    final colon = char == ':';
    final hidden = 1 - shown;
    return ImageFiltered(
      enabled: hidden > 0.01,
      imageFilter: ImageFilter.blur(sigmaX: 6 * hidden, sigmaY: 6 * hidden),
      child: Opacity(
        opacity: shown.clamp(0, 1),
        child: Transform.translate(
          offset: Offset(0, 46 * (0.45 * hidden - (colon ? 0.06 : 0))),
          child: SizedBox(
            width: colon ? 12 : 23,
            child: Text(char, textAlign: TextAlign.center, style: _Countdown._style),
          ),
        ),
      ),
    );
  }
}

/// A time ahead, under its name: on the left, or at the [end].
class _AheadTime extends StatelessWidget {
  const _AheadTime({required this.name, required this.time, this.end = false});

  final String name;
  final DateTime time;
  final bool end;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: end ? CrossAxisAlignment.end : CrossAxisAlignment.start,
    spacing: 1,
    children: [
      Text(
        name,
        style: const TextStyle(fontSize: 11, height: 1.3, color: SkyColors.nightSoft),
      ),
      Text(
        formatClock(time),
        style: const TextStyle(
          fontSize: 15,
          height: 1.3,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.15,
          fontFeatures: [FontFeature.tabularFigures()],
          color: SkyColors.nightInk,
        ),
      ),
    ],
  );
}

/// "Anuluj": a glass pill that takes the start back.
class _CancelChip extends StatelessWidget {
  const _CancelChip({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 34,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0x1AFFFFFF),
          borderRadius: const BorderRadius.all(Radius.circular(17)),
          border: Border.all(color: const Color(0x24FFFFFF)),
        ),
        child: const Text(
          'Anuluj',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Color(0xDBFFFFFF),
          ),
        ),
      ),
    ),
  );
}

/// A part under the counter that comes up in its turn ([index]) on the
/// start.
class _Step extends StatelessWidget {
  const _Step({required this.index, required this.burst, required this.child});

  final int index;
  final Animation<double> burst;
  final Widget child;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: burst,
    builder: (context, child) {
      final shown = _Burst.progress(
        _Burst.secondsOf(burst),
        1 + index * 0.12,
        0.5,
        const Cubic(0.2, 0.8, 0.2, 1),
      );
      return Opacity(
        opacity: shown,
        child: Transform.translate(offset: Offset(0, 8 * (1 - shown)), child: child),
      );
    },
    child: child,
  );
}

/// The darkening of the sky away from the moon once the night has started.
class _DuskPainter extends CustomPainter {
  const _DuskPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = ellipseShader(
          Offset(size.width / 2, size.height * 0.3),
          size.width * 0.95,
          size.height * 0.72,
          const [Color(0x00070920), Color(0x00070920), Color(0x75070920)],
          const [0, 0.28, 1],
        ),
    );
  }

  @override
  bool shouldRepaint(_DuskPainter old) => false;
}
