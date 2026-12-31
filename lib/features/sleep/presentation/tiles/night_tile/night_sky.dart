import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/night_stars.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/real_moon.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/sky_parts.dart';
import 'package:gym_force/shared/ui/ambient_clock.dart';

/// The sky at an hour: how much of the night card's four skies shows, and
/// where the sun and the moon are on their way.
class SkyLight {
  const SkyLight({
    required this.day,
    required this.dawn,
    required this.dusk,
    required this.stars,
    required this.sun,
    required this.moon,
  });

  /// The sky at [now]: the day's from about 7:00 to 18:00, the dawn's from
  /// 4:00 and the dusk's until 22:00 over the night's, and the stars where
  /// the night shows. The sun goes from 5:30 to 18:30, the moon from 19:30
  /// to 4:30.
  factory SkyLight.at(DateTime now) {
    final h = now.hour + now.minute / 60 + now.second / 3600;
    final day = _ramp(h, 6.6, 7.8) * (1 - _ramp(h, 16.8, 18));
    final dawn = h < 9 ? _ramp(h, 4, 5.5) : 0.0;
    final dusk = h >= 16 ? 1 - _ramp(h, 20.5, 22) : 0.0;
    return SkyLight(
      day: day,
      dawn: dawn,
      dusk: dusk,
      stars: (1 - day) * (1 - 0.75 * math.max(dawn, dusk)),
      sun: (h - 5.5) / 13,
      moon: ((h - 19.5) % 24) / 9,
    );
  }

  /// How much of each sky shows over the night's, 0…1.
  final double day;
  final double dawn;
  final double dusk;
  final double stars;

  /// How far the sun and the moon are on their way: 0 rising, 1 setting.
  final double sun;
  final double moon;

  /// Whether the day's sky is the one that shows: the text turns dark.
  bool get isDay => day > 0.5;

  /// Whether a light sky shows low over the horizon: the switch's text
  /// turns dark.
  bool get isLow => math.max(day, math.max(dawn, dusk)) > 0.5;

  /// How high a body on its way at [t] is over the horizon: 1 at the top,
  /// 0 on the horizon, below it a little before and after its way, and -1
  /// far below.
  static double heightOf(double t) => t > -0.3 && t < 1.3 ? math.sin(math.pi * t) : -1;

  static double _ramp(double h, double from, double to) {
    final t = ((h - from) / (to - from)).clamp(0.0, 1.0);
    return t * t * (3 - 2 * t);
  }

  @override
  bool operator ==(Object other) =>
      other is SkyLight &&
      other.day == day &&
      other.dawn == dawn &&
      other.dusk == dusk &&
      other.stars == stars &&
      other.sun == sun &&
      other.moon == moon;

  @override
  int get hashCode => Object.hash(day, dawn, dusk, stars, sun, moon);
}

/// The night card's colours over its sky: light on the night's, dark on the
/// day's. The switch at the bottom turns dark already when the sky is light
/// low over the horizon.
class SkyInk {
  const SkyInk({
    required this.ink,
    required this.soft,
    required this.glass,
    required this.line,
    required this.low,
    required this.lowSoft,
    required this.glassLow,
    required this.lineLow,
    required this.dotAsleep,
    required this.dotWoke,
    required this.halo,
    required this.dayness,
  });

  /// The ink for [light].
  factory SkyInk.of(SkyLight light) => light.isDay
      ? day
      : light.isLow
      ? twilight
      : night;

  static const night = SkyInk(
    ink: Color(0xFFFFFFFF),
    soft: Color(0xADFFFFFF),
    glass: Color(0x1AFFFFFF),
    line: Color(0x29FFFFFF),
    low: Color(0xFFFFFFFF),
    lowSoft: Color(0xADFFFFFF),
    glassLow: Color(0x1FFFFFFF),
    lineLow: Color(0x2EFFFFFF),
    dotAsleep: Color(0xFFE6E9FF),
    dotWoke: Color(0xFFFFC94F),
    halo: 1,
    dayness: 0,
  );

  /// The night's, with the switch on a light horizon.
  static const twilight = SkyInk(
    ink: Color(0xFFFFFFFF),
    soft: Color(0xADFFFFFF),
    glass: Color(0x1AFFFFFF),
    line: Color(0x29FFFFFF),
    low: Color(0xFF141833),
    lowSoft: Color(0xBD141833),
    glassLow: Color(0x5CFFFFFF),
    lineLow: Color(0x80FFFFFF),
    dotAsleep: Color(0xFFE6E9FF),
    dotWoke: Color(0xFFFFC94F),
    halo: 1,
    dayness: 0,
  );

  static const day = SkyInk(
    ink: Color(0xFF141833),
    soft: Color(0xAD141833),
    glass: Color(0x6BFFFFFF),
    line: Color(0xBFFFFFFF),
    low: Color(0xFF141833),
    lowSoft: Color(0xBD141833),
    glassLow: Color(0x5CFFFFFF),
    lineLow: Color(0x80FFFFFF),
    dotAsleep: Color(0xFF3B3F8C),
    dotWoke: Color(0xFFE5801F),
    halo: 0,
    dayness: 1,
  );

  /// Text and its quieter kind.
  final Color ink;
  final Color soft;

  /// A glass fill and its edge.
  final Color glass;
  final Color line;

  /// The same over the horizon, for the switch.
  final Color low;
  final Color lowSoft;
  final Color glassLow;
  final Color lineLow;

  /// The dots of falling asleep and of waking up.
  final Color dotAsleep;
  final Color dotWoke;

  /// How strong the dark glow under the text is, 0…1: it keeps light text
  /// readable on a light patch of the night's sky.
  final double halo;

  /// 0 on the night's sky, 1 on the day's.
  final double dayness;

  /// The glow under text.
  List<Shadow> get textHalo => halo <= 0
      ? const []
      : [
          Shadow(
            color: const Color(0xFF12163A).withValues(alpha: 0.4 * halo),
            offset: const Offset(0, 1),
            blurRadius: 10,
          ),
        ];

  /// The card's shadow: dark blue at night, blue and warm by day.
  List<BoxShadow> get cardShadows => BoxShadow.lerpList(_nightShadows, _dayShadows, dayness)!;

  static const _nightShadows = [
    BoxShadow(color: Color(0xB312163A), offset: Offset(0, 18), blurRadius: 40, spreadRadius: -18),
    BoxShadow(color: Color(0x00F0965A), offset: Offset(0, 10), blurRadius: 24, spreadRadius: -16),
  ];
  static const _dayShadows = [
    BoxShadow(color: Color(0x735C64BE), offset: Offset(0, 18), blurRadius: 36, spreadRadius: -18),
    BoxShadow(color: Color(0x80F0965A), offset: Offset(0, 10), blurRadius: 24, spreadRadius: -16),
  ];

  static SkyInk lerp(SkyInk a, SkyInk b, double t) {
    Color c(Color x, Color y) => Color.lerp(x, y, t)!;
    return SkyInk(
      ink: c(a.ink, b.ink),
      soft: c(a.soft, b.soft),
      glass: c(a.glass, b.glass),
      line: c(a.line, b.line),
      low: c(a.low, b.low),
      lowSoft: c(a.lowSoft, b.lowSoft),
      glassLow: c(a.glassLow, b.glassLow),
      lineLow: c(a.lineLow, b.lineLow),
      dotAsleep: c(a.dotAsleep, b.dotAsleep),
      dotWoke: c(a.dotWoke, b.dotWoke),
      halo: ui.lerpDouble(a.halo, b.halo, t)!,
      dayness: ui.lerpDouble(a.dayness, b.dayness, t)!,
    );
  }
}

/// Changes the ink smoothly when the sky turns.
class SkyInkTween extends Tween<SkyInk> {
  SkyInkTween({super.end});

  @override
  SkyInk lerp(double t) => SkyInk.lerp(begin!, end!, t);
}

/// The night card's sky at the hour: the night's, with the dusk's, the
/// dawn's and the day's over it as much as [light] says, and twinkling
/// stars where the night shows.
class NightSky extends StatelessWidget {
  const NightSky({super.key, required this.light});

  final SkyLight light;

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      RepaintBoundary(child: CustomPaint(painter: _SkyPainter(light))),
      if (light.stars > 0.01)
        Opacity(opacity: light.stars.clamp(0.0, 1.0), child: const _Stars()),
    ],
  );
}

class _Stars extends HookWidget {
  const _Stars();

  @override
  Widget build(BuildContext context) =>
      // The stars twinkle over seconds, so the slow pace is enough.
      StarField(seconds: useAmbientSeconds(pace: AmbientPace.slow));
}

class _SkyPainter extends CustomPainter {
  const _SkyPainter(this.light);

  final SkyLight light;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final bottom = Offset(size.width / 2, size.height);
    canvas.drawRect(rect, Paint()..shader = _diagonal.createShader(rect));

    void layer(double opacity, void Function() paint) {
      if (opacity <= 0.001) return;
      canvas.saveLayer(rect, Paint()..color = Color.fromRGBO(0, 0, 0, opacity.clamp(0, 1)));
      paint();
      canvas.restore();
    }

    layer(light.dusk, () {
      canvas
        ..drawRect(
          rect,
          Paint()
            ..shader = const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF1B2057),
                Color(0xFF2B2A70),
                Color(0xFF5B3585),
                Color(0xFFA3447C),
                Color(0xFFE0655E),
                Color(0xFFF58A4B),
                Color(0xFFFBB45C),
              ],
              stops: [0, 0.38, 0.58, 0.73, 0.86, 0.95, 1],
            ).createShader(rect),
        )
        ..drawRect(
          rect,
          Paint()
            ..shader = ellipseShader(
              bottom,
              size.width * 0.64,
              size.height * 0.46,
              const [Color(0xF2FFBE78), Color(0x8CF0705C), Color(0x00AA4678)],
              const [0, 0.46, 1],
            ),
        );
    });

    layer(light.dawn, () {
      canvas
        ..drawRect(rect, Paint()..shader = _diagonal.createShader(rect))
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
              bottom,
              size.width * 0.64,
              size.height * 0.5,
              const [Color(0xFAFFCE8A), Color(0x9EF6967E), Color(0x00BE6896)],
              const [0, 0.44, 1],
            ),
        );
    });

    layer(light.day, () {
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
            ..shader = ellipseShader(
              Offset(size.width / 2, size.height * 0.62),
              size.width * 0.7,
              size.height * 0.6,
              const [Color(0xE6FFEEB6), Color(0x80FFDCA8), Color(0x00FFD2AC)],
              const [0, 0.42, 1],
            ),
        );
    });
  }

  /// The night's sky, darker towards the bottom right.
  static const _diagonal = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [SkyColors.night800, SkyColors.night900],
  );

  @override
  bool shouldRepaint(_SkyPainter old) => old.light != light;
}

/// The size of the sun and the moon on the card.
const orbSize = 56.0;

/// The sun: a disc of warm light with a glow around it.
class SunOrb extends StatelessWidget {
  const SunOrb({super.key});

  @override
  Widget build(BuildContext context) => const SizedBox.square(
    dimension: orbSize,
    child: DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          radius: cornerRadius,
          colors: [Color(0xFFFFFEF4), Color(0xFFFFF4C6), Color(0xFFFFDD88), Color(0xFFFFC762)],
          stops: [0, 0.28, 0.54, 0.71],
        ),
        boxShadow: [
          BoxShadow(color: Color(0x80FFF4CC), spreadRadius: 5),
          BoxShadow(color: Color(0xD9FFD87C), blurRadius: 26, spreadRadius: 8),
          BoxShadow(color: Color(0x66FFC06E), blurRadius: 60, spreadRadius: 16),
        ],
      ),
    ),
  );
}

/// The moon, with a faint glow around it.
class MoonOrb extends StatelessWidget {
  const MoonOrb({super.key});

  @override
  Widget build(BuildContext context) => const DecoratedBox(
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      boxShadow: [BoxShadow(color: Color(0x38D6DEFF), blurRadius: 34, spreadRadius: 10)],
    ),
    child: RealMoon(size: orbSize),
  );
}
