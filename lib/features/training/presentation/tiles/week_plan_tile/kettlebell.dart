import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:health_force_mockup/shared/ui/svg_path.dart';
import 'package:material_ui/material_ui.dart';

/// The colours a kettlebell comes in: the body from its lit side ([light])
/// over [base] to its shadow ([deep]), and the number painted on its face
/// ([ink]).
class BellColors {
  const BellColors({
    required this.light,
    required this.base,
    required this.deep,
    required this.ink,
  });

  /// A training still ahead: graphite.
  static const plan = BellColors(
    light: Color(0xFF7C8170),
    base: Color(0xFF465146),
    deep: Color(0xFF30332C),
    ink: Color(0xFFFFFEFA),
  );

  /// Today's training: the apricot of a Pebble that needs an action.
  static const todo = BellColors(
    light: Color(0xFFFFDAB7),
    base: Color(0xFFEEA273),
    deep: Color(0xFF733818),
    ink: Color(0xFF733818),
  );

  /// A training going on: the sea green of a Pebble in progress.
  static const active = BellColors(
    light: Color(0xFFC8DCD5),
    base: Color(0xFF84A59A),
    deep: Color(0xFF2E5148),
    ink: Color(0xFF2E5148),
  );

  /// A training done: the green of a Pebble that is done.
  static const done = BellColors(
    light: Color(0xFFDCE8CA),
    base: Color(0xFFA5BB8C),
    deep: Color(0xFF405736),
    ink: Color(0xFF405736),
  );

  /// A training missed: the brick red of a Pebble that was not done.
  static const missed = BellColors(
    light: Color(0xFFF0B5A5),
    base: Color(0xFFC67763),
    deep: Color(0xFF702F24),
    ink: Color(0xFF702F24),
  );

  final Color light;
  final Color base;
  final Color deep;
  final Color ink;

  static BellColors lerp(BellColors a, BellColors b, double t) => BellColors(
    light: Color.lerp(a.light, b.light, t)!,
    base: Color.lerp(a.base, b.base, t)!,
    deep: Color.lerp(a.deep, b.deep, t)!,
    ink: Color.lerp(a.ink, b.ink, t)!,
  );
}

class _BellColorsTween extends Tween<BellColors> {
  _BellColorsTween({super.end});

  @override
  BellColors lerp(double t) => BellColors.lerp(begin!, end!, t);
}

/// The box of the drawing, in the units its parts are given in.
const _box = Size(44, 54);

/// The flat round face the number is painted on.
const _faceCenter = Offset(22, 35.4);
const _faceRadius = 10.4;

/// The number: its size, and how far under the middle of the face its
/// baseline is.
const _numberSize = 12.5;
const _numberDrop = 4.5;

final _handle = svgPath('M12 26 C10 15.5 12 5.6 22 5.6 C32 5.6 34 15.5 32 26');
final _grip = svgPath('M15.2 11.6 C16.8 8.4 19.2 7.3 22 7.3');

/// A ball with a flat base to stand on.
final _body = svgPath('M15.13 50 A16.5 16.5 0 1 1 28.87 50 Z');
final _tick = svgPath('M32.6 23.6 L34.8 25.8 L38.7 21.4');

/// The outline of the ball in dashes, for a place a bell can be put on.
final _bodyDashes = _dashed(_body, dash: 2.6, gap: 2.8);

Path _dashed(Path outline, {required double dash, required double gap}) {
  final dashes = Path();
  for (final metric in outline.computeMetrics()) {
    for (var start = 0.0; start < metric.length; start += dash + gap) {
      dashes.addPath(
        metric.extractPath(start, math.min(start + dash, metric.length)),
        Offset.zero,
      );
    }
  }
  return dashes;
}

/// A kettlebell from the front, standing on its base: the handle, the ball
/// and on its face [number], like the kilograms painted on a real one.
///
/// When [colors] change, the old ones go over into the new.
class Kettlebell extends StatelessWidget {
  const Kettlebell({
    super.key,
    required this.colors,
    this.number,
    this.ticked = false,
    this.toppled = false,
  });

  /// How much room a kettlebell takes.
  static const size = Size(52, 64);

  final BellColors colors;

  /// Painted on the face; null leaves the face empty.
  final int? number;

  /// With a white tick badge on its shoulder.
  final bool ticked;

  /// Lying on its side, the handle to the left. The number stays upright.
  final bool toppled;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder(
    tween: _BellColorsTween(end: colors),
    duration: const Duration(milliseconds: 350),
    builder: (context, colors, _) => CustomPaint(
      size: size,
      painter: _KettlebellPainter(
        colors: colors,
        number: number,
        ticked: ticked,
        toppled: toppled,
        textStyle: DefaultTextStyle.of(context).style,
      ),
    ),
  );
}

class _KettlebellPainter extends CustomPainter {
  const _KettlebellPainter({
    required this.colors,
    required this.number,
    required this.ticked,
    required this.toppled,
    required this.textStyle,
  });

  final BellColors colors;
  final int? number;
  final bool ticked;
  final bool toppled;
  final TextStyle textStyle;

  /// Where the middle of the face is once the bell lies on its side.
  static const _toppledFace = Offset(31.4, 33.5);

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..save()
      ..scale(size.width / _box.width)
      ..save();
    if (toppled) {
      // Mirrored first, so the light stays on its upper left; then turned
      // about the middle of the ball and moved to rest on the same floor.
      canvas
        ..translate(9, -1.5)
        ..translate(22, 35)
        ..rotate(-math.pi / 2)
        ..translate(-22, -35)
        ..translate(_box.width, 0)
        ..scale(-1, 1);
    }

    final tones = [colors.light, colors.base, colors.deep];
    canvas
      ..drawPath(
        _handle,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5.4
          ..strokeCap = StrokeCap.round
          ..shader = LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: tones,
            stops: const [0, 0.55, 1],
          ).createShader(_handle.getBounds()),
      )
      // Light along the top of the grip.
      ..drawPath(
        _grip,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.3
          ..strokeCap = StrokeCap.round
          ..color = const Color(0x73FFFFFF),
      );

    final ball = _body.getBounds();
    canvas
      ..drawPath(
        _body,
        Paint()
          ..shader = ui.Gradient.radial(
            ball.topLeft + Offset(ball.width * 0.34, ball.height * 0.24),
            ball.width * 0.85,
            tones,
            const [0, 0.48, 1],
          ),
      )
      // The face: a flat disc a shade lighter, with a pressed-in edge.
      ..drawCircle(
        _faceCenter,
        _faceRadius,
        Paint()..color = const Color(0x1AFFFFFF),
      )
      ..drawCircle(
        _faceCenter,
        _faceRadius,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.8
          ..color = colors.deep.withValues(alpha: 0.35),
      )
      // The shine on the shoulder of the ball.
      ..save()
      ..translate(13.6, 26.4)
      ..rotate(-48 * math.pi / 180)
      ..drawOval(
        Rect.fromCenter(center: Offset.zero, width: 10.4, height: 4),
        Paint()..color = const Color(0x61FFFFFF),
      )
      ..restore()
      ..restore();

    if (number case final number?) {
      _paintNumber(
        canvas,
        number,
        textStyle.copyWith(color: colors.ink),
        toppled ? _toppledFace : _faceCenter,
      );
    }

    if (ticked) {
      const badge = Offset(35.6, 23.4);
      canvas
        ..drawCircle(badge, 6.2, Paint()..color = const Color(0xFFFFFFFF))
        ..drawCircle(
          badge,
          6.2,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 0.8
            ..color = colors.deep.withValues(alpha: 0.3),
        )
        ..drawPath(
          _tick,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round
            ..color = colors.deep,
        );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_KettlebellPainter old) =>
      old.colors != colors ||
      old.number != number ||
      old.ticked != ticked ||
      old.toppled != toppled ||
      old.textStyle != textStyle;
}

/// The place of a kettlebell that is not there: just [number], where the
/// face of the bell would be.
///
/// An [open] place is one a bell can be put on: it shows the pale shape of
/// a bell with a dashed outline.
class KettlebellPlace extends StatelessWidget {
  const KettlebellPlace({
    super.key,
    required this.color,
    this.number,
    this.open = false,
  });

  final Color color;

  /// Null leaves the place without a number.
  final int? number;
  final bool open;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);

    return TweenAnimationBuilder(
      tween: ColorTween(end: color),
      duration: still ? Duration.zero : const Duration(milliseconds: 200),
      builder: (context, color, _) => TweenAnimationBuilder(
        tween: Tween<double>(end: open ? 1 : 0),
        duration: still ? Duration.zero : const Duration(milliseconds: 300),
        builder: (context, shape, _) => CustomPaint(
          size: Kettlebell.size,
          painter: _PlacePainter(
            color: color!,
            number: number,
            shape: shape,
            textStyle: DefaultTextStyle.of(context).style,
          ),
        ),
      ),
    );
  }
}

class _PlacePainter extends CustomPainter {
  const _PlacePainter({
    required this.color,
    required this.number,
    required this.shape,
    required this.textStyle,
  });

  final Color color;
  final int? number;

  /// How much of the bell's shape shows, from 0 to 1.
  final double shape;
  final TextStyle textStyle;

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..save()
      ..scale(size.width / _box.width);
    if (shape > 0) {
      canvas
        ..drawPath(
          _handle,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 5.4
            ..strokeCap = StrokeCap.round
            ..color = color.withValues(alpha: 0.2 * shape),
        )
        ..drawPath(
          _body,
          Paint()..color = const Color(0xFFFFFFFF).withValues(alpha: shape),
        )
        ..drawPath(
          _body,
          Paint()..color = color.withValues(alpha: 0.12 * shape),
        )
        ..drawPath(
          _bodyDashes,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.2
            ..color = color.withValues(alpha: 0.6 * shape),
        );
    }
    if (number case final number?) {
      _paintNumber(
        canvas,
        number,
        textStyle.copyWith(color: color),
        _faceCenter,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_PlacePainter old) =>
      old.color != color ||
      old.number != number ||
      old.shape != shape ||
      old.textStyle != textStyle;
}

/// Paints [number] in bold figures of the same width around [face], the
/// middle of a bell's face, on a canvas in the units of the drawing.
void _paintNumber(Canvas canvas, int number, TextStyle style, Offset face) {
  final text = TextPainter(
    text: TextSpan(
      text: '$number',
      style: style.copyWith(
        fontSize: _numberSize,
        height: 1,
        fontWeight: FontWeight.w700,
        letterSpacing: 0,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    ),
    textDirection: TextDirection.ltr,
  )..layout();
  final baseline = text.computeDistanceToActualBaseline(
    TextBaseline.alphabetic,
  );
  text
    ..paint(
      canvas,
      Offset(face.dx - text.width / 2, face.dy + _numberDrop - baseline),
    )
    ..dispose();
}
