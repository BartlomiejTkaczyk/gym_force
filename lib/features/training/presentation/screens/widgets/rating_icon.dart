import 'package:flutter/widgets.dart';
import 'package:health_force_mockup/features/training/domain/enums/set_rating.dart';
import 'package:health_force_mockup/shared/ui/svg_path.dart';

/// The drawing of a rating: a feather for Prosta, a target for
/// Odpowiednia, an anvil for Za ciężka. Outlined, on a 24-point grid.
class RatingIcon extends StatelessWidget {
  const RatingIcon(
    this.rating, {
    super.key,
    this.size = 16,
    required this.color,
  });

  final SetRating rating;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: CustomPaint(painter: _RatingIconPainter(rating, color)),
  );
}

class _RatingIconPainter extends CustomPainter {
  _RatingIconPainter(this.rating, this.color);

  final SetRating rating;
  final Color color;

  static final _feather = [
    svgPath(
      'M14.086 18.412A2 2 0 0 1 12.67 19H5v-7.672a2 2 0 0 1 .586 -1.414'
      'L11.75 3.75a6 6 0 1 1 8.49 8.49z',
    ),
    svgPath('M16 8 2 22'),
    svgPath('M17.488 15H9'),
  ];

  static final _target = [
    for (final radius in const [10.0, 6.0, 2.0])
      Path()..addOval(
        Rect.fromCircle(center: const Offset(12, 12), radius: radius),
      ),
  ];

  static final _anvil = [
    svgPath('M7 10H6a4 4 0 0 1-4-4 1 1 0 0 1 1-1h4'),
    svgPath(
      'M7 5a1 1 0 0 1 1-1h13a1 1 0 0 1 1 1 7 7 0 0 1-7 7H8a1 1 0 0 1-1-1z',
    ),
    svgPath('M9 12v5'),
    svgPath('M15 12v5'),
    svgPath(
      'M5 20a3 3 0 0 1 3-3h8a3 3 0 0 1 3 3 1 1 0 0 1-1 1H6a1 1 0 0 1-1-1',
    ),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 24, size.height / 24);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.25
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final paths = switch (rating) {
      SetRating.easy => _feather,
      SetRating.right => _target,
      SetRating.hard => _anvil,
    };
    for (final path in paths) {
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(_RatingIconPainter old) =>
      old.rating != rating || old.color != color;
}
