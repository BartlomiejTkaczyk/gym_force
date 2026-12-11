import 'package:flutter/widgets.dart';

/// Where a measurement goes on the figure: the tape across the body at
/// [y], from [x1] to [x2], and its label on one side, its middle at
/// [labelY]. All in the figure's own 320 × 340 box.
class FigureSpot {
  const FigureSpot({
    required this.y,
    required this.x1,
    required this.x2,
    required this.onLeft,
    required this.labelY,
  });

  final double y;
  final double x1;
  final double x2;
  final bool onLeft;
  final double labelY;
}

/// The figure of a standing man from the front, like the ones on anatomy
/// charts, with a dashed tape at each of [spots] and a line from the tape
/// towards its label.
class BodyFigurePainter extends CustomPainter {
  const BodyFigurePainter({required this.spots});

  /// The box the figure is drawn in; the body's centre line is at the
  /// middle of its width.
  static const boxSize = Size(320, 340);

  /// The labels are this wide, and the lines from the tapes stop
  /// [labelReach] from the side.
  static const labelWidth = 84.0;
  static const labelReach = 78.0;

  final List<FigureSpot> spots;

  static const _mid = 160.0;

  /// The right half of the silhouette, from the top of the head round to
  /// the crotch: x from the centre line, y, and whether the line turns
  /// sharply there (the armpit and the crotch). The left half is its mirror
  /// image.
  static const _rightHalf = <(double, double, bool)>[
    // The head, the jaw, the neck.
    (0, 6, false), (9, 7.5, false), (14.5, 12.5, false), (16, 21, false),
    (16.5, 27, false), (15, 33.5, false), (12.5, 40, false), (11.5, 46, false),
    (12, 52, false),
    // The trapezius and the shoulder.
    (20, 57, false), (32, 62, false), (39, 66.5, false), (42, 74, false),
    // Down the outside of the arm to the hand.
    (44, 90, false), (46.5, 110, false), (50, 132, false), (52, 146, false),
    (53.5, 165, false), (54.5, 178, false), (54, 187, false),
    (50.5, 196, false),
    // The hand, then up the inside of the arm to the armpit.
    (46.5, 196.5, false), (45, 190, false), (44.5, 183, false),
    (43.5, 176, false), (41, 160, false), (37, 140, false), (32, 120, false),
    (27.5, 104, true),
    // The side of the body: the waist, the hip.
    (26, 118, false), (24, 145, false), (26, 162, false), (29, 179, false),
    // Down the outside of the leg: the thigh, the knee, the calf, the
    // ankle, the foot.
    (29.5, 200, false), (28.5, 226, false), (28.5, 250, false),
    (32.5, 272, false), (31.5, 290, false), (29, 311, false), (33, 324, false),
    (31, 331.5, false),
    // The sole, then up the inside of the leg to the crotch.
    (21, 332, false), (17.5, 326, false), (20, 311, false), (14, 275, false),
    (11, 252, false), (6.5, 222, false), (3.5, 200, false),
    (1.5, 187, true),
  ];

  /// A smooth closed line through the points of both halves (Catmull-Rom
  /// turned into Bézier curves). At a corner the line stops and starts
  /// again, so it turns sharply there.
  static final Path _figure = () {
    final points = [
      for (final (x, y, corner) in _rightHalf) (_mid + x, y, corner),
      // The top of the head is on the centre line: once is enough.
      for (final (x, y, corner) in _rightHalf.skip(1).toList().reversed)
        (_mid - x, y, corner),
    ];
    final count = points.length;
    (double, double, bool) at(int i) => points[(i + count) % count];

    final path = Path()..moveTo(at(0).$1, at(0).$2);
    for (var i = 0; i < count; i++) {
      final p1 = at(i);
      final p2 = at(i + 1);
      // Past a corner there is no neighbour to lean on: the curve leaves
      // and arrives straight.
      final p0 = p1.$3 ? p1 : at(i - 1);
      final p3 = p2.$3 ? p2 : at(i + 2);
      path.cubicTo(
        p1.$1 + (p2.$1 - p0.$1) / 6,
        p1.$2 + (p2.$2 - p0.$2) / 6,
        p2.$1 - (p3.$1 - p1.$1) / 6,
        p2.$2 - (p3.$2 - p1.$2) / 6,
        p2.$1,
        p2.$2,
      );
    }
    return path..close();
  }();

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..save()
      ..scale(size.width / boxSize.width, size.height / boxSize.height)
      ..drawPath(
        _figure,
        Paint()
          ..isAntiAlias = true
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFCE99), Color(0xFFEDA370), Color(0xFFBC653C)],
            stops: [0, 0.45, 1],
          ).createShader(Offset.zero & boxSize),
      );

    final tape = Paint()
      ..color = const Color(0xD9FFFFFF)
      ..strokeWidth = 1.5;
    final lead = Paint()
      ..color = const Color(0x59FFFFFF)
      ..strokeWidth = 1;
    final dot = Paint()..color = const Color(0xFFFFFFFF);

    for (final spot in spots) {
      // The tape around the part: dashes of 3 with gaps of 3.
      for (var x = spot.x1; x < spot.x2; x += 6) {
        canvas.drawLine(
          Offset(x, spot.y),
          Offset((x + 3).clamp(spot.x1, spot.x2), spot.y),
          tape,
        );
      }
      // From the tape to its label.
      final bodyEnd = spot.onLeft ? spot.x1 : spot.x2;
      final labelEdge = spot.onLeft ? labelReach : boxSize.width - labelReach;
      canvas
        ..drawLine(
          Offset(bodyEnd, spot.y),
          Offset(labelEdge, spot.labelY),
          lead,
        )
        ..drawCircle(Offset(bodyEnd, spot.y), 2.5, dot);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(BodyFigurePainter oldDelegate) =>
      oldDelegate.spots != spots;
}
