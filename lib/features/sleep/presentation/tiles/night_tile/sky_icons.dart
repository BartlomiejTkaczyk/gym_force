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

/// A four-pointed sparkle, filled.
class Sparkle extends StatelessWidget {
  const Sparkle({super.key, required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.square(size), painter: SparklePainter(color));
}

/// Paints a [Sparkle] filling its box.
class SparklePainter extends CustomPainter {
  const SparklePainter(this.color);

  final Color color;

  static final _shape = Path()
    ..moveTo(12, 2.8)
    ..quadraticBezierTo(13.2, 10.8, 21.2, 12)
    ..quadraticBezierTo(13.2, 13.2, 12, 21.2)
    ..quadraticBezierTo(10.8, 13.2, 2.8, 12)
    ..quadraticBezierTo(10.8, 10.8, 12, 2.8)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 24);
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..strokeJoin = StrokeJoin.round;
    canvas
      ..drawPath(_shape, paint)
      ..drawPath(_shape, paint..style = PaintingStyle.stroke);
  }

  @override
  bool shouldRepaint(SparklePainter old) => old.color != color;
}
