import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:health_force_mockup/features/profile/domain/enums/supplement_color.dart';
import 'package:health_force_mockup/features/profile/domain/enums/supplement_shape.dart';
import 'package:health_force_mockup/features/profile/presentation/screens/widgets/supplement_art/supplement_palette.dart';
import 'package:health_force_mockup/features/profile/presentation/screens/widgets/supplement_art/svg_path.dart';

/// A supplement drawn in its shape and colour. Decoration only: the
/// supplement's name is always next to it.
///
/// [tilt] turns the drawing, in degrees.
class SupplementArt extends StatelessWidget {
  const SupplementArt({
    super.key,
    required this.shape,
    required this.color,
    required this.width,
    this.tilt = 0,
  });

  final SupplementShape shape;
  final SupplementColor color;
  final double width;
  final double tilt;

  @override
  Widget build(BuildContext context) => Transform.rotate(
    angle: tilt * math.pi / 180,
    child: CustomPaint(
      size: Size(width, width * _box.height / _box.width),
      painter: _SupplementPainter(shape, color.tones),
    ),
  );
}

/// The box every shape is drawn in.
const _box = Size(64, 40);

class _SupplementPainter extends CustomPainter {
  const _SupplementPainter(this.shape, this.tones);

  final SupplementShape shape;
  final SupplementTones tones;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / _box.width, size.height / _box.height);
    switch (shape) {
      case SupplementShape.capsule:
        _capsule(canvas);
      case SupplementShape.softgel:
        _softgel(canvas);
      case SupplementShape.tablet:
        _tablet(canvas);
      case SupplementShape.caplet:
        _caplet(canvas);
      case SupplementShape.gummy:
        _gummy(canvas);
      case SupplementShape.scoop:
        _scoop(canvas);
      case SupplementShape.drop:
        _drop(canvas);
    }
  }

  @override
  bool shouldRepaint(_SupplementPainter oldDelegate) =>
      oldDelegate.shape != shape || oldDelegate.tones != tones;

  /// The colour from light at the top through the base to deep at the bottom.
  Paint _fill(Rect bounds, {double opacity = 1}) => _linear(
    bounds,
    [tones.light, tones.base, tones.deep],
    const [0, 0.42, 1],
    opacity: opacity,
  );

  /// A flat face, lit from above.
  Paint _face(Rect bounds) =>
      _linear(bounds, [tones.light, tones.base], const [0, 1]);

  /// A round side: dark at both ends.
  Paint _side(Rect bounds) => _linear(
    bounds,
    [tones.deep, tones.base, tones.deep],
    const [0, 0.45, 1],
    horizontal: true,
  );

  /// A cap in the colour, shaded like a cylinder, over a white body.
  void _capsule(Canvas canvas) {
    canvas
      ..save()
      ..translate(0, 4)
      ..drawPath(_capsuleBody, _white(_capsuleBody.getBounds()))
      ..drawPath(_capsuleCap, _fill(_capsuleCap.getBounds()))
      ..drawPath(_capsuleSeam, _line(_ink(0.12), 1.2))
      ..drawPath(_capsuleOutline, _edge)
      ..drawPath(_capsuleCapShine, _line(_light(0.7), 2.6))
      ..drawPath(_capsuleBodyShine, _line(_light(1), 2.2))
      ..drawCircle(const Offset(11.5, 15.5), 1.2, _solid(_light(0.8)))
      ..restore();
  }

  /// A see-through oval with the liquid glowing inside and a seam round it.
  void _softgel(Canvas canvas) {
    final shell = _oval(32, 20, 23, 12.5);
    canvas
      ..drawOval(shell, _fill(shell, opacity: 0.92))
      ..drawOval(
        _oval(34, 23.5, 15, 6),
        _solid(tones.light.withValues(alpha: 0.45)),
      )
      ..drawPath(_softgelSeam, _line(tones.deep.withValues(alpha: 0.3), 1))
      ..drawOval(shell, _edge)
      ..drawPath(_softgelShine, _line(_light(0.85), 2.6))
      ..drawCircle(const Offset(42.5, 12.4), 1.5, _solid(_light(0.85)));
  }

  /// A round tablet seen a little from above: its edge, the face and a score
  /// line across it.
  void _tablet(Canvas canvas) {
    final face = _oval(32, 19, 19, 11);
    canvas
      ..drawPath(_tabletSide, _side(_tabletSide.getBounds()))
      ..drawOval(face, _face(face))
      ..drawOval(_oval(32, 19, 15.5, 8.4), _line(_light(0.35), 1.2))
      ..drawPath(_tabletScore, _line(tones.deep.withValues(alpha: 0.35), 1.6))
      ..drawPath(_tabletOutline, _edge)
      ..drawPath(_tabletShine, _line(_light(0.8), 2.2));
  }

  /// An oblong tablet seen a little from above, with a score line across the
  /// middle.
  void _caplet(Canvas canvas) {
    final side = RRect.fromLTRBR(7, 15, 57, 31, const Radius.circular(8));
    final face = RRect.fromLTRBR(7, 10, 57, 26, const Radius.circular(8));
    canvas
      ..drawRRect(side, _side(side.outerRect))
      ..drawRRect(face, _face(face.outerRect))
      ..drawPath(_capletScore, _line(tones.deep.withValues(alpha: 0.35), 1.6))
      ..drawPath(_capletOutline, _edge)
      ..drawPath(_capletShineLeft, _line(_light(0.85), 2.2))
      ..drawPath(_capletShineRight, _line(_light(0.55), 2.2));
  }

  /// A little see-through gummy bear: head with ears, paws, a round belly, a
  /// snout and eyes.
  void _gummy(Canvas canvas) {
    // One gradient over the whole bear, so its parts join into one jelly.
    final jelly = _linear(
      const Rect.fromLTRB(0, 2, 64, 38),
      [tones.light, tones.base, tones.deep],
      const [0, 0.4, 1],
    );
    final edge = _line(_edgeColor, 0.8);

    void part(Rect oval, [double degrees = 0]) {
      canvas
        ..save()
        ..translate(oval.center.dx, oval.center.dy)
        ..rotate(degrees * math.pi / 180)
        ..translate(-oval.center.dx, -oval.center.dy)
        // The edge first, so the parts drawn later cover it where they join.
        ..drawOval(oval, edge)
        ..drawOval(oval, jelly)
        ..restore();
    }

    canvas.save();
    // A tall shape: drawn a size up, so it looks as big as the wide ones.
    _scaleAround(canvas, 1.2);
    canvas.saveLayer(null, Paint()..color = const Color.fromRGBO(0, 0, 0, 0.94));
    part(_circle(26.2, 5.8, 3.4));
    part(_circle(37.8, 5.8, 3.4));
    part(_oval(22.6, 21, 3.6, 5.6), 35);
    part(_oval(41.4, 21, 3.6, 5.6), -35);
    part(_oval(26.2, 34, 4.6, 4));
    part(_oval(37.8, 34, 4.6, 4));
    part(_oval(32, 25.5, 9.6, 10));
    part(_circle(32, 11.4, 7.4));
    final eye = _solid(tones.deep.withValues(alpha: 0.55));
    canvas
      ..restore()
      ..drawOval(
        _oval(32, 14, 2.4, 1.7),
        _solid(tones.light.withValues(alpha: 0.7)),
      )
      ..drawCircle(const Offset(29.2, 10.4), 0.95, eye)
      ..drawCircle(const Offset(34.8, 10.4), 0.95, eye)
      ..save()
      ..translate(28.4, 7.4)
      ..rotate(-25 * math.pi / 180)
      ..drawOval(_oval(0, 0, 2.2, 1.2), _solid(_light(0.7)))
      ..restore()
      ..drawPath(_gummyShine, _line(_light(0.55), 2))
      ..restore();
  }

  /// A measuring scoop in the colour, heaped with white powder.
  void _scoop(Canvas canvas) {
    final grain = _solid(_ink(0.14));
    canvas
      ..drawPath(_scoopHandle, _fill(_scoopHandle.getBounds()))
      ..drawPath(_scoopHandle, _edge)
      ..drawCircle(const Offset(55.4, 21.2), 1.5, _solid(_light(0.85)))
      ..drawPath(_scoopCup, _fill(_scoopCup.getBounds()))
      ..drawPath(_scoopCup, _edge)
      ..drawPath(_scoopPowder, _white(_scoopPowder.getBounds()))
      ..drawPath(_scoopPowder, _edge)
      ..drawCircle(const Offset(14, 13.4), 0.7, grain)
      ..drawCircle(const Offset(20.5, 11.2), 0.7, grain)
      ..drawCircle(const Offset(25.5, 14), 0.7, grain)
      ..drawPath(_scoopPowderShine, _line(_light(1), 1.8))
      ..drawRRect(
        RRect.fromLTRBR(4.8, 16, 33.2, 19.2, const Radius.circular(1.6)),
        _solid(_ink(0.12)),
      )
      ..drawPath(_scoopCupShine, _line(_light(0.6), 2));
  }

  /// A drop of the liquid, with light down its side.
  void _drop(Canvas canvas) {
    canvas.save();
    _scaleAround(canvas, 1.1);
    canvas
      ..drawPath(_dropOutline, _fill(_dropOutline.getBounds()))
      ..drawPath(_dropOutline, _edge)
      ..drawPath(_dropShine, _line(_light(0.8), 2.4))
      ..drawCircle(const Offset(38.2, 22.5), 1.4, _solid(_light(0.6)))
      ..restore();
  }
}

// The paths, copied from the SVG drawings.
final _capsuleBody = svgPath('M30 3.6 H47.6 A12.4 12.4 0 0 1 47.6 28.4 H30 Z');
final _capsuleCap = svgPath(
  'M35.2 3 H16 A13 13 0 0 0 16 29 H35.2 Q36.8 29 36.8 27.4 V4.6 '
  'Q36.8 3 35.2 3 Z',
);
final _capsuleSeam = svgPath('M37.6 5 V27');
final _capsuleOutline = svgPath(
  'M16 3 H47.6 A13 13 0 0 1 47.6 29 H16 A13 13 0 0 1 16 3 Z',
);
final _capsuleCapShine = svgPath('M7.5 11.5 Q9.5 7 16 6.6 H32');
final _capsuleBodyShine = svgPath('M41 7.6 H49 Q54.5 8 56.4 12.4');

final _softgelSeam = svgPath('M9.5 20.5 Q32 24.5 54.5 20.5');
final _softgelShine = svgPath('M14.5 15.5 Q19.5 9.4 31 8.8');

final _tabletSide = svgPath('M13 19 V23.5 A19 11 0 0 0 51 23.5 V19 Z');
final _tabletScore = svgPath('M15.5 19 H48.5');
final _tabletOutline = svgPath(
  'M13 19 V23.5 A19 11 0 0 0 51 23.5 V19 A19 11 0 0 0 13 19 Z',
);
final _tabletShine = svgPath('M17.5 14.5 Q22.5 9.2 32 8.6');

final _capletScore = svgPath('M32 12.4 V23.6');
final _capletOutline = svgPath(
  'M7 18 V23 A8 8 0 0 0 15 31 H49 A8 8 0 0 0 57 23 V18 '
  'A8 8 0 0 0 49 10 H15 A8 8 0 0 0 7 18 Z',
);
final _capletShineLeft = svgPath('M12.5 14.2 H27');
final _capletShineRight = svgPath('M37 14.2 H51');

final _gummyShine = svgPath('M26.6 20.5 Q25.6 26.5 27.8 31');

final _scoopHandle = svgPath(
  'M29 18.2 H56 Q59.2 18.2 59.2 21.2 Q59.2 24.2 56 24.2 H29 Z',
);
final _scoopCup = svgPath(
  'M6 17.5 H32 V27.5 Q32 35.5 24 35.5 H14 Q6 35.5 6 27.5 Z',
);
final _scoopPowder = svgPath('M6.5 17 Q9.5 7.8 19 7 Q28.5 7.8 31.5 17 Z');
final _scoopPowderShine = svgPath('M12.5 11.8 Q15 9.2 18.5 8.8');
final _scoopCupShine = svgPath('M10 22 V28.5');

final _dropOutline = svgPath(
  'M32 2.5 C32 2.5 19 17.5 19 25.5 A13 13 0 0 0 45 25.5 '
  'C45 17.5 32 2.5 32 2.5 Z',
);
final _dropShine = svgPath('M25.2 21 Q23.6 27.4 27.2 31.4');

/// A faint edge, so the white parts stand out on white.
const _edgeColor = Color(0x1A141833);
final _edge = Paint()
  ..style = PaintingStyle.stroke
  ..strokeWidth = 1
  ..color = _edgeColor;

Paint _linear(
  Rect bounds,
  List<Color> colors,
  List<double> stops, {
  bool horizontal = false,
  double opacity = 1,
}) => Paint()
  ..shader = LinearGradient(
    begin: horizontal ? Alignment.centerLeft : Alignment.topCenter,
    end: horizontal ? Alignment.centerRight : Alignment.bottomCenter,
    colors: [for (final color in colors) color.withValues(alpha: opacity)],
    stops: stops,
  ).createShader(bounds);

/// White, shaded like a lit cylinder.
Paint _white(Rect bounds) => _linear(
  bounds,
  const [Color(0xFFFFFFFF), Color(0xFFF3F4FA), Color(0xFFD4D8E8)],
  const [0, 0.55, 1],
);

Paint _line(Color color, double width) => Paint()
  ..style = PaintingStyle.stroke
  ..strokeWidth = width
  ..strokeCap = StrokeCap.round
  ..color = color;

Paint _solid(Color color) => Paint()..color = color;

Color _light(double opacity) => Color.fromRGBO(255, 255, 255, opacity);

Color _ink(double opacity) => Color.fromRGBO(20, 24, 51, opacity);

Rect _oval(double centerX, double centerY, double radiusX, double radiusY) =>
    Rect.fromCenter(
      center: Offset(centerX, centerY),
      width: radiusX * 2,
      height: radiusY * 2,
    );

Rect _circle(double centerX, double centerY, double radius) =>
    Rect.fromCircle(center: Offset(centerX, centerY), radius: radius);

/// Scales what is drawn next around the middle of the box.
void _scaleAround(Canvas canvas, double scale) => canvas
  ..translate(_box.width / 2, _box.height / 2)
  ..scale(scale)
  ..translate(-_box.width / 2, -_box.height / 2);
