import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:health_force_mockup/shared/ui/svg_path.dart';

/// The foods that stand for the macros on the plate: a fish for protein,
/// butter for fat, a slice of bread for carbs. Seen from above, each drawn
/// in a 64 × 64 box around its middle.
enum Food {
  fish,
  butter,
  bread;

  /// The outer edge, for the dashed shape of the goal's portion.
  Path get outline => switch (this) {
    Food.fish => _fishOutline,
    Food.butter => _butterOutline,
    Food.bread => _breadOutline,
  };

  /// Draws the food in its 64 × 64 box.
  void paint(Canvas canvas) => switch (this) {
    Food.fish => _paintFish(canvas),
    Food.butter => _paintButter(canvas),
    Food.bread => _paintBread(canvas),
  };
}

final _fishOutline = svgPath(
  'M7 32C11 21 25 15.5 37 18.5c5.5 1.4 9.5 5 12 9.5L58 19.5c1.8 6.5 1.8 '
  '18.5 0 25L49 36c-2.5 4.5-6.5 8-12 9.5C25 48.5 11 43 7 32Z',
);
final _butterOutline = svgPath(
  'M14 19h36a5 5 0 0 1 5 5v18a5 5 0 0 1-5 5H14a5 5 0 0 1-5-5V24a5 5 0 0 '
  '1 5-5Z',
);
final _breadOutline = svgPath(
  'M13 23C10.5 13 21 8 32 8s21.5 5 19 15c-.8 3.5 0 5.5 0 9v19c0 3.3-2.2 '
  '5-5 5H18c-2.8 0-5-1.7-5-5V32c0-3.5.8-5.5 0-9Z',
);

/// A fill running down [path] (or across, with [begin] and [end]) through
/// [colors] at [stops], measured on the path's own bounds as in SVG.
Paint _gradient(
  Path path,
  List<Color> colors,
  List<double> stops, {
  Alignment begin = Alignment.topCenter,
  Alignment end = Alignment.bottomCenter,
}) => Paint()
  ..shader = LinearGradient(
    begin: begin,
    end: end,
    colors: colors,
    stops: stops,
  ).createShader(path.getBounds());

Paint _fill(Color color, [double opacity = 1]) =>
    Paint()..color = color.withValues(alpha: opacity);

Paint _line(Color color, double width, [double opacity = 1]) => Paint()
  ..style = PaintingStyle.stroke
  ..color = color.withValues(alpha: opacity)
  ..strokeWidth = width
  ..strokeCap = StrokeCap.round;

const _white = Color(0xFFFFFFFF);

final _fishTail = svgPath(
  'M49 28L58 19.5c1.8 6.5 1.8 18.5 0 25L49 36c1.2-2.6 1.2-5.4 0-8Z',
);
final _fishTailLines = svgPath('M52.5 29.5l4-3.5M53 32h4.5M52.5 34.5l4 3.5');
final _fishGill = svgPath('M21.5 21.5q4.5 10.5 0 21');
final _fishFin = svgPath('M26 34.5q5.5 .5 7.5 5-6 1-8.5-2.5Z');
final _fishScales = svgPath(
  'M30.5 26q2.2 2.2 0 4.4M36 25q2.2 2.2 0 4.4M41.5 26.5q2.2 2.2 0 4.4',
);
final _fishMouth = svgPath('M8.5 33.8q1.8 .9 3.4 0');
final _fishShine = svgPath('M16 23.5q9-5 19.5-3');

void _paintFish(Canvas canvas) {
  canvas
    ..drawPath(
      _fishOutline,
      _gradient(
        _fishOutline,
        const [
          Color(0xFF2A74C4),
          Color(0xFF4D9BE4),
          Color(0xFFB3D7F6),
          Color(0xFFE6F2FD),
        ],
        const [0.1, 0.45, 0.78, 1],
      ),
    )
    ..drawPath(_fishTail, _fill(const Color(0xFF2A74C4), 0.85))
    ..drawPath(_fishTailLines, _line(_white, 1, 0.5))
    ..drawPath(_fishGill, _line(const Color(0xFF1D5AA0), 1.2, 0.55))
    ..drawPath(_fishFin, _fill(const Color(0xFF2A74C4), 0.75))
    ..drawPath(_fishScales, _line(_white, 1, 0.55))
    ..drawCircle(const Offset(14.5, 29), 2.9, _fill(_white))
    ..drawCircle(const Offset(14.9, 29.1), 1.5, _fill(const Color(0xFF141833)))
    ..drawPath(_fishMouth, _line(const Color(0xFF1D5AA0), 1))
    ..drawPath(_fishShine, _line(_white, 1.6, 0.5));
}

final _butterBlock = svgPath(
  'M13.5 19h23a4.5 4.5 0 0 1 4.5 4.5v19a4.5 4.5 0 0 1-4.5 4.5h-23A4.5 4.5 '
  '0 0 1 9 42.5v-19A4.5 4.5 0 0 1 13.5 19Z',
);
final _butterBlockTop = svgPath(
  'M13.5 19h23a4.5 4.5 0 0 1 4.5 4.5v13a4.5 4.5 0 0 1-4.5 4.5h-23A4.5 4.5 '
  '0 0 1 9 36.5v-13A4.5 4.5 0 0 1 13.5 19Z',
);
final _butterShine = svgPath('M13.5 27v-2.5q0-1.5 1.5-1.5h15');
final _patSide = svgPath(
  'M47 21h5a2.5 2.5 0 0 1 2.5 2.5v20a2.5 2.5 0 0 1-2.5 2.5h-5a2.5 2.5 0 0 '
  '1-2.5-2.5v-20A2.5 2.5 0 0 1 47 21Z',
);
final _patTop = svgPath(
  'M47 21h5a2.5 2.5 0 0 1 2.5 2.5v14a2.5 2.5 0 0 1-2.5 2.5h-5a2.5 2.5 0 0 '
  '1-2.5-2.5v-14A2.5 2.5 0 0 1 47 21Z',
);

void _paintButter(Canvas canvas) {
  Paint side(Path path) => _gradient(
    path,
    const [Color(0xFFE6B942), Color(0xFFD09D26)],
    const [0, 1],
  );
  Paint top(Path path) => _gradient(
    path,
    const [Color(0xFFFFF3B8), Color(0xFFF5D55F)],
    const [0, 1],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  canvas
    ..drawPath(_butterBlock, side(_butterBlock))
    ..drawPath(_butterBlockTop, top(_butterBlockTop))
    ..drawPath(_butterShine, _line(_white, 1.7, 0.9))
    // The pat cut off it, fallen a little aside.
    ..save()
    ..translate(49.5, 34)
    ..rotate(8 * math.pi / 180)
    ..translate(-49.5, -34)
    ..drawPath(_patSide, side(_patSide))
    ..drawPath(_patTop, top(_patTop))
    ..drawLine(
      const Offset(47.6, 25),
      const Offset(47.6, 34),
      _line(_white, 1.3, 0.85),
    )
    ..restore();
}

final _breadCrumb = svgPath(
  'M17 23.5C15.3 16 23 12 32 12s16.7 4 15 11.5c-.7 3.3 0 5.5 0 8.5v18c0 '
  '1.3-.7 2-2 2H19c-1.3 0-2-.7-2-2V32c0-3 .7-5.2 0-8.5Z',
);
final _breadShine = svgPath('M21 18.5q4-3.5 10-3.8');

void _paintBread(Canvas canvas) {
  canvas
    ..drawPath(
      _breadOutline,
      _gradient(
        _breadOutline,
        const [Color(0xFFE6AE3F), Color(0xFFC2831C)],
        const [0, 1],
      ),
    )
    ..drawPath(
      _breadCrumb,
      _gradient(
        _breadCrumb,
        const [Color(0xFFFFF2C6), Color(0xFFF6D77C)],
        const [0, 1],
      ),
    );
  final hole = _fill(const Color(0xFFE3BD5C), 0.85);
  for (final (x, y, rx, ry) in const [
    (25.0, 24.0, 2.2, 1.6),
    (37.0, 29.5, 1.8, 2.3),
    (27.0, 39.5, 2.0, 1.5),
    (39.5, 43.0, 1.6, 1.3),
    (33.5, 19.0, 1.3, 1.0),
    (22.5, 46.5, 1.2, 1.0),
  ]) {
    canvas.drawOval(
      Rect.fromCenter(center: Offset(x, y), width: rx * 2, height: ry * 2),
      hole,
    );
  }
  canvas.drawPath(_breadShine, _line(_white, 1.8, 0.8));
}
