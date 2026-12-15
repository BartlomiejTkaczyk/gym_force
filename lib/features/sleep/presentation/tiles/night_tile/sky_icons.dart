import 'package:flutter/widgets.dart';

/// What a [MoonIcon] has beside it: nothing, a minus or a plus.
enum MoonMark { none, minus, plus }

/// A crescent moon drawn as a line, as the mockup's icons are, optionally
/// with a minus or a plus beside it.
class MoonIcon extends StatelessWidget {
  const MoonIcon({
    super.key,
    required this.color,
    this.size = 20,
    this.strokeWidth = 2,
    this.mark = MoonMark.none,
  });

  final Color color;
  final double size;

  /// Line width in the icon's 24-unit box.
  final double strokeWidth;
  final MoonMark mark;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size.square(size),
    painter: _MoonIconPainter(color, strokeWidth, mark),
  );
}

class _MoonIconPainter extends CustomPainter {
  const _MoonIconPainter(this.color, this.strokeWidth, this.mark);

  final Color color;
  final double strokeWidth;
  final MoonMark mark;

  static final _moon = Path()
    ..moveTo(20.985, 12.486)
    ..arcToPoint(
      const Offset(11.512, 3.014),
      radius: const Radius.circular(9),
      largeArc: true,
    )
    ..cubicTo(11.917, 2.992, 12.129, 3.474, 11.914, 3.817)
    ..arcToPoint(
      const Offset(20.182, 12.085),
      radius: const Radius.circular(6),
      clockwise: false,
    )
    ..cubicTo(20.526, 11.87, 21.007, 12.081, 20.985, 12.486);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 24);
    final line = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(_moon, line);
    if (mark != MoonMark.none) {
      canvas.drawLine(const Offset(18, 5), const Offset(22, 5), line);
    }
    if (mark == MoonMark.plus) {
      canvas.drawLine(const Offset(20, 3), const Offset(20, 7), line);
    }
  }

  @override
  bool shouldRepaint(_MoonIconPainter old) =>
      old.color != color || old.strokeWidth != strokeWidth || old.mark != mark;
}

/// The sun drawn as a line: a disc with eight rays, as the mockup's icons
/// are.
class SunIcon extends StatelessWidget {
  const SunIcon({
    super.key,
    required this.color,
    this.size = 20,
    this.strokeWidth = 2,
  });

  final Color color;
  final double size;

  /// Line width in the icon's 24-unit box.
  final double strokeWidth;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size.square(size),
    painter: _SunIconPainter(color, strokeWidth),
  );
}

class _SunIconPainter extends CustomPainter {
  const _SunIconPainter(this.color, this.strokeWidth);

  final Color color;
  final double strokeWidth;

  /// Each ray, from its inner end to its outer one.
  static const _rays = [
    (Offset(12, 2), Offset(12, 4)),
    (Offset(12, 20), Offset(12, 22)),
    (Offset(4.93, 4.93), Offset(6.34, 6.34)),
    (Offset(17.66, 17.66), Offset(19.07, 19.07)),
    (Offset(2, 12), Offset(4, 12)),
    (Offset(20, 12), Offset(22, 12)),
    (Offset(6.34, 17.66), Offset(4.93, 19.07)),
    (Offset(19.07, 4.93), Offset(17.66, 6.34)),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 24);
    final line = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(const Offset(12, 12), 4, line);
    for (final (from, to) in _rays) {
      canvas.drawLine(from, to, line);
    }
  }

  @override
  bool shouldRepaint(_SunIconPainter old) =>
      old.color != color || old.strokeWidth != strokeWidth;
}
