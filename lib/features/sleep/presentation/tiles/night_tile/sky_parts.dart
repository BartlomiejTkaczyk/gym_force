import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:health_force_mockup/features/sleep/presentation/formatters/sleep_formats.dart';

/// Colours of the night card.
abstract final class SkyColors {
  static const night800 = Color(0xFF1F2560);
  static const night900 = Color(0xFF12163A);

  /// Text on the night sky.
  static const nightInk = Color(0xFFFFFFFF);
  static const nightSoft = Color(0x9EFFFFFF);

  /// Text on the day sky.
  static const dayInk = Color(0xFF141833);
  static const daySoft = Color(0xA8141833);

  /// The pebbles' colours, which the rating takes.
  static const noneLight = Color(0xFFE4E6EA);
  static const noneMid = Color(0xFFBFC3CB);
  static const noneDark = Color(0xFF5B6271);
  static const doneLight = Color(0xFFC8DFCF);
  static const doneMid = Color(0xFF94B89F);
  static const doneDark = Color(0xFF365C43);
  static const missedLight = Color(0xFFEE5E52);
  static const missedMid = Color(0xFFB51D14);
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

/// A part of the card that opens to its full height or closes to nothing,
/// changing smoothly, so the card grows and shrinks. What is in a closed
/// fold cannot be seen or used.
///
/// The fold does not clip its content: it fades instead, so the shadows of
/// what is in it are whole.
class SkyFold extends StatelessWidget {
  const SkyFold({
    super.key,
    required this.open,
    required this.child,
    this.delay = const Duration(milliseconds: 120),
    this.fadeInDelay = const Duration(milliseconds: 150),
    this.fadeInDuration = const Duration(milliseconds: 300),
  });

  final bool open;
  final Widget child;

  /// How long the fold waits before it opens or closes.
  final Duration delay;

  /// When its content starts to show once it opens, and how long it takes.
  final Duration fadeInDelay;
  final Duration fadeInDuration;

  static const _resize = Duration(milliseconds: 550);

  @override
  Widget build(BuildContext context) {
    final resizeTotal = delay + _resize;
    final fadeTotal = fadeInDelay + fadeInDuration;
    return AnimatedAlign(
      alignment: Alignment.topCenter,
      heightFactor: open ? 1 : 0,
      duration: resizeTotal,
      curve: Interval(
        delay.inMilliseconds / resizeTotal.inMilliseconds,
        1,
        curve: skyEase,
      ),
      child: AnimatedOpacity(
        opacity: open ? 1 : 0,
        duration: open ? fadeTotal : const Duration(milliseconds: 200),
        curve: open
            ? Interval(fadeInDelay.inMilliseconds / fadeTotal.inMilliseconds, 1)
            : Curves.linear,
        child: IgnorePointer(
          ignoring: !open,
          child: ExcludeSemantics(excluding: !open, child: child),
        ),
      ),
    );
  }
}

/// A fine grain over the morning's sky: specks of white of uneven strength,
/// lightening the sky under them softly.
class SkyGrain extends StatelessWidget {
  const SkyGrain({super.key});

  @override
  Widget build(BuildContext context) =>
      const IgnorePointer(child: CustomPaint(painter: _GrainPainter()));
}

class _GrainPainter extends CustomPainter {
  const _GrainPainter();

  /// The grain's tile, made once and repeated over the sky.
  static final ui.Image _tile = _makeTile();

  static const _tileSize = 160;

  /// How many strengths the specks come in.
  static const _strengths = 8;

  static ui.Image _makeTile() {
    final random = math.Random(7);
    final specks = List.generate(_strengths, (_) => <double>[]);
    for (var y = 0; y < _tileSize; y++) {
      for (var x = 0; x < _tileSize; x++) {
        specks[random.nextInt(_strengths)].addAll([x + 0.5, y + 0.5]);
      }
    }
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    for (var strength = 0; strength < _strengths; strength++) {
      final alpha = 0.6 * (0.3 + 0.4 * (strength + 0.5) / _strengths);
      canvas.drawRawPoints(
        ui.PointMode.points,
        Float32List.fromList(specks[strength]),
        Paint()
          ..color = const Color(0xFFFFFFFF).withValues(alpha: alpha)
          ..strokeWidth = 1
          ..strokeCap = StrokeCap.square,
      );
    }
    final picture = recorder.endRecording();
    final tile = picture.toImageSync(_tileSize, _tileSize);
    picture.dispose();
    return tile;
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = ImageShader(
          _tile,
          TileMode.repeated,
          TileMode.repeated,
          Matrix4.identity().storage,
        )
        ..blendMode = BlendMode.softLight
        // Its strength: 0.55.
        ..color = const Color(0x8C000000),
    );
  }

  @override
  bool shouldRepaint(_GrainPainter old) => false;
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
  List<BoxShadow> lerp(double t) => BoxShadow.lerpList(begin, end, t) ?? const [];
}

class _OuterShadowPainter extends CustomPainter {
  _OuterShadowPainter(this.shadows, this.radius);

  final List<BoxShadow> shadows;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final box = RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius));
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
/// the units small beside them: in an italic of the evening, or [plain] in
/// the card's own type.
class DurationFigure extends StatelessWidget {
  const DurationFigure({
    super.key,
    required this.minutes,
    required this.ink,
    required this.soft,
    this.plain = false,
    this.lifted = false,
  });

  final int minutes;
  final Color ink;
  final Color soft;
  final bool plain;

  /// Whether the numbers have a light edge under them, for the day sky.
  final bool lifted;

  @override
  Widget build(BuildContext context) {
    final hours = minutes ~/ 60;
    final rest = minutes % 60;
    final parts = [
      if (hours > 0) (hours, 'h'),
      if (rest > 0 || hours == 0) (rest, 'min'),
    ];
    final number = plain
        ? TextStyle(
            fontSize: 40,
            height: 1,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.8,
            color: ink,
            shadows: lifted
                ? const [Shadow(color: Color(0x8CFFFFFF), offset: Offset(0, 1))]
                : null,
          )
        : TextStyle(
            fontSize: 46,
            height: 1,
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.w300,
            color: ink,
          );
    final unit = TextStyle(
      fontSize: plain ? 15 : 13,
      height: 1,
      fontWeight: FontWeight.w500,
      color: soft,
    );

    return Semantics(
      label: formatDuration(minutes),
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
                Text('$value', style: number),
                Text(name, style: unit),
              ],
            ),
        ],
      ),
    );
  }
}
