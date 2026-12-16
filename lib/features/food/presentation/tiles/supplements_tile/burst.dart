import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

/// One burst: what flies out of a spot when something is done. A soft flash
/// and a ring that spreads out, then dots, little squares and star sparks in
/// [colors] flying out in every direction, falling a little and fading.
///
/// Each shot is new: giving a [Burst] another one plays it from the start.
class BurstShot {
  BurstShot({
    required List<Color> colors,
    required int count,
    required this.distance,
    this.delay = Duration.zero,
  }) : ring = colors.first,
       _bits = _bitsOf(colors, count, distance, math.Random());

  /// The colour of the ring.
  final Color ring;

  /// How far the bits fly, about.
  final double distance;

  /// How long after the shot is given it starts.
  final Duration delay;

  final List<_Bit> _bits;

  /// The flash takes this long.
  static const _flashMs = 380.0;

  /// The ring takes this long.
  static const _ringMs = 750.0;

  /// From the shot being given to its last bit gone.
  Duration get length => Duration(
    milliseconds:
        delay.inMilliseconds +
        _bits
            .map((bit) => bit.delayMs + bit.durationMs)
            .fold(_ringMs, (longest, bit) => math.max(longest, bit))
            .ceil(),
  );

  static List<_Bit> _bitsOf(
    List<Color> colors,
    int count,
    double distance,
    math.Random random,
  ) => [
    for (var i = 0; i < count; i++)
      () {
        final star = i % 4 == 1;
        return _Bit(
          shape: star
              ? _BitShape.star
              : i % 3 == 0
              ? _BitShape.square
              : _BitShape.dot,
          size: star ? 10 + random.nextDouble() * 5 : 5 + random.nextDouble() * 5,
          angle: i / count * 2 * math.pi + (random.nextDouble() - 0.5) * 0.55,
          reach: distance * (0.7 + random.nextDouble() * 0.5),
          color: colors[i % colors.length],
          spin: 180 + random.nextDouble() * 360,
          durationMs: 900 + random.nextDouble() * 400,
          delayMs: random.nextDouble() * 60,
        );
      }(),
  ];
}

enum _BitShape { dot, square, star }

class _Bit {
  const _Bit({
    required this.shape,
    required this.size,
    required this.angle,
    required this.reach,
    required this.color,
    required this.spin,
    required this.durationMs,
    required this.delayMs,
  });

  final _BitShape shape;
  final double size;

  /// Where it flies, in radians from the right.
  final double angle;
  final double reach;
  final Color color;

  /// How far it has turned when it is gone, in degrees.
  final double spin;
  final double durationMs;
  final double delayMs;
}

/// Plays [shot] out of the middle of [child], over everything around it,
/// so the bits can fly past the card's edge. Plays nothing while the system
/// asks for less motion.
class Burst extends HookWidget {
  const Burst({super.key, required this.shot, required this.child});

  /// The latest burst; null for none.
  final BurstShot? shot;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final link = useMemoized(LayerLink.new);
    final portal = useMemoized(OverlayPortalController.new);
    final clock = useAnimationController();
    // The shot on show; a new one may cut the last one short.
    final playing = useRef<BurstShot?>(null);
    final still = MediaQuery.disableAnimationsOf(context);

    useEffect(() {
      final shot = this.shot;
      if (shot == null || still) return null;
      var gone = false;
      // Shown once the frame that gave the shot is built.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (gone) return;
        playing.value = shot;
        portal.show();
        clock
          ..duration = shot.length
          ..forward(from: 0).whenCompleteOrCancel(() {
            if (playing.value == shot && portal.isShowing) portal.hide();
          });
      });
      return () => gone = true;
    }, [shot]);

    return OverlayPortal(
      controller: portal,
      overlayChildBuilder: (context) => Align(
        alignment: Alignment.topLeft,
        child: CompositedTransformFollower(
          link: link,
          targetAnchor: Alignment.center,
          followerAnchor: Alignment.center,
          showWhenUnlinked: false,
          child: IgnorePointer(
            child: CustomPaint(
              size: Size.zero,
              painter: _BurstPainter(playing, clock),
            ),
          ),
        ),
      ),
      child: CompositedTransformTarget(link: link, child: child),
    );
  }
}

/// Draws the shot on show around the origin, at the time [clock] is at.
class _BurstPainter extends CustomPainter {
  _BurstPainter(this.playing, this.clock) : super(repaint: clock);

  final ObjectRef<BurstShot?> playing;
  final Animation<double> clock;

  static const _ringCurve = Cubic(0.2, 0.7, 0.3, 1);
  static const _bitCurve = Cubic(0.12, 0.75, 0.3, 1);

  /// How far down a bit falls by the end.
  static const _fall = 16.0;

  @override
  void paint(Canvas canvas, Size size) {
    final shot = playing.value;
    if (shot == null || !clock.isAnimating) return;
    final ms =
        clock.value * shot.length.inMilliseconds - shot.delay.inMilliseconds;
    if (ms < 0) return;
    _flash(canvas, ms);
    _ring(canvas, shot, ms);
    for (final bit in shot._bits) {
      _bit(canvas, bit, ms - bit.delayMs);
    }
  }

  /// A white glow that swells and fades.
  void _flash(Canvas canvas, double ms) {
    final t = ms / BurstShot._flashMs;
    if (t >= 1) return;
    final eased = Curves.easeOut.transform(t);
    final scale = 0.4 + 1.6 * eased;
    final opacity = 0.95 * (1 - eased);
    const white = Color(0xFFFFFFFF);
    canvas.drawCircle(
      Offset.zero,
      20 * scale,
      Paint()
        ..shader = RadialGradient(
          colors: [
            white.withValues(alpha: opacity),
            white.withValues(alpha: 0.85 * opacity),
            white.withValues(alpha: 0),
          ],
          stops: const [0, 0.35, 0.7],
        ).createShader(Rect.fromCircle(center: Offset.zero, radius: 28.3 * scale)),
    );
  }

  /// A ring in the shot's first colour, spreading out past the bits.
  void _ring(Canvas canvas, BurstShot shot, double ms) {
    final t = ms / BurstShot._ringMs;
    if (t >= 1) return;
    final eased = _ringCurve.transform(t);
    final end = shot.distance * 1.1 / 16;
    final scale = 0.35 + (end - 0.35) * eased;
    canvas.drawCircle(
      Offset.zero,
      14.75 * scale,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5 * scale
        ..color = shot.ring.withValues(alpha: 1 - eased),
    );
  }

  /// A bit at [ms] into its flight: out to most of its reach, then on,
  /// down a little, shrinking, turning and fading.
  void _bit(Canvas canvas, _Bit bit, double ms) {
    final t = (ms / bit.durationMs).clamp(0.0, 1.0);
    if (t >= 1) return;
    final p = _bitCurve.transform(t);
    final out = Offset(math.cos(bit.angle), math.sin(bit.angle)) * bit.reach;
    final Offset at;
    final double scale;
    final double turn;
    final double opacity;
    if (p <= 0.45) {
      final k = p / 0.45;
      at = out * 0.8 * k;
      scale = 0.6 + 0.5 * k;
      turn = 0;
      opacity = 1;
    } else {
      final k = (p - 0.45) / 0.55;
      at = Offset.lerp(out * 0.8, out + const Offset(0, _fall), k)!;
      scale = 1.1 - 0.9 * k;
      turn = bit.spin * k;
      opacity = 1 - k;
    }

    canvas
      ..save()
      ..translate(at.dx, at.dy)
      ..scale(scale)
      ..rotate(turn * math.pi / 180);
    final paint = Paint()..color = bit.color.withValues(alpha: opacity);
    final half = bit.size / 2;
    switch (bit.shape) {
      case _BitShape.dot:
        canvas.drawCircle(Offset.zero, half, paint);
      case _BitShape.square:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCircle(center: Offset.zero, radius: half),
            const Radius.circular(2),
          ),
          paint,
        );
      case _BitShape.star:
        canvas.drawPath(_star(bit.size), paint);
    }
    canvas.restore();
  }

  /// A four-pointed star [size] across, around the origin.
  static Path _star(double size) {
    final u = size / 100;
    Offset p(double x, double y) => Offset((x - 50) * u, (y - 50) * u);
    final points = [
      p(50, 0),
      p(62, 38),
      p(100, 50),
      p(62, 62),
      p(50, 100),
      p(38, 62),
      p(0, 50),
      p(38, 38),
    ];
    return Path()..addPolygon(points, true);
  }

  @override
  bool shouldRepaint(_BurstPainter old) => false;
}
