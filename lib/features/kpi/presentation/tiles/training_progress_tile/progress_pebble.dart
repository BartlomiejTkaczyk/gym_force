import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// The colours of a small pebble: its lit side, its shadow side and what is
/// drawn on it.
class ProgressPebbleLook {
  const ProgressPebbleLook({
    required this.body,
    required this.shade,
    required this.ink,
    required this.frayed,
  });

  /// The "done" green of the Pebbles on Home.
  static const done = ProgressPebbleLook(
    body: Color(0xFFDCE8CA),
    shade: Color(0xFFA5BB8C),
    ink: Color(0xFF405736),
    frayed: false,
  );

  /// The "not done" red of the Pebbles on Home.
  static const missed = ProgressPebbleLook(
    body: Color(0xFFF0B5A5),
    shade: Color(0xFFC67763),
    ink: Color(0xFF702F24),
    frayed: true,
  );

  /// The shape of "not done" in black: a training that was skipped.
  static const skipped = ProgressPebbleLook(
    body: Color(0xFF54574D),
    shade: Color(0xFF1C201A),
    ink: Color(0xFFF6F5F1),
    frayed: true,
  );

  final Color body;
  final Color shade;
  final Color ink;

  /// Whether the stone is angular with an uneven edge, not round and calm.
  final bool frayed;
}

/// A small, still pebble: a stone in the colours of [look] with [letter]
/// on it, or [icon] when it has no letter.
class ProgressPebble extends StatelessWidget {
  const ProgressPebble({
    super.key,
    required this.look,
    this.letter,
    this.icon,
    this.size = 28,
  });

  final ProgressPebbleLook look;
  final String? letter;
  final IconData? icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    final letter = this.letter;
    // The icon of a Pebble is this share of its stone.
    final iconSize = size * 0.35;

    return SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: _StonePainter(look),
        child: Center(
          child: letter != null
              ? Text(
                  letter,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: iconSize * 1.25,
                    height: 1,
                    fontWeight: FontWeight.w700,
                    color: look.ink,
                  ),
                )
              : Icon(icon, size: iconSize * 1.2, color: look.ink),
        ),
      ),
    );
  }
}

class _StonePainter extends CustomPainter {
  const _StonePainter(this.look);

  final ProgressPebbleLook look;

  /// How far each of the stone's edge points is from the centre, as a
  /// share of the radius, going round from the top.
  static const _calm = [1.0, 0.97, 1.0, 0.95, 0.99, 0.96, 1.0, 0.94];
  static const _frayed = [1.0, 0.86, 0.98, 0.84, 1.0, 0.88, 0.96, 0.83, 0.99];

  @override
  void paint(Canvas canvas, Size size) {
    final centre = size.center(Offset.zero);
    final radius = size.shortestSide / 2;
    final shares = look.frayed ? _frayed : _calm;
    final points = [
      for (final (index, share) in shares.indexed)
        centre +
            Offset.fromDirection(
              -math.pi / 2 + index * 2 * math.pi / shares.length,
              radius * share,
            ),
    ];

    // A closed line through the points: smooth for a calm stone, with a
    // tighter curve, and so sharper corners, for a frayed one.
    final tension = look.frayed ? 10.0 : 6.0;
    Offset at(int i) => points[(i + points.length) % points.length];
    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (var i = 0; i < points.length; i++) {
      final c1 = at(i) + (at(i + 1) - at(i - 1)) / tension;
      final c2 = at(i + 1) - (at(i + 2) - at(i)) / tension;
      path.cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, at(i + 1).dx, at(i + 1).dy);
    }
    path.close();

    canvas
      ..drawPath(
        path.shift(Offset(0, radius * 0.12)),
        Paint()
          ..color = const Color(0x2E323125)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, radius * 0.18),
      )
      ..drawPath(
        path,
        Paint()
          ..isAntiAlias = true
          ..shader = RadialGradient(
            center: const Alignment(-0.35, -0.45),
            radius: 1.05,
            colors: [look.body, look.body, look.shade],
            stops: const [0, 0.45, 1],
          ).createShader(Offset.zero & size),
      );
  }

  @override
  bool shouldRepaint(_StonePainter oldDelegate) => oldDelegate.look != look;
}
