import 'dart:ui';

final _token = RegExp(r'[MLHVQCAZ]|-?(?:\d+\.?\d*|\.\d+)');

/// A [Path] from SVG path data, e.g. `M30 3.6 H47.6 A12.4 12.4 0 0 1 47.6
/// 28.4 Z`.
///
/// Reads the absolute commands M, L, H, V, Q, C, A and Z: enough for the
/// supplement drawings, whose paths are copied from SVG.
Path svgPath(String data) {
  final tokens = [for (final match in _token.allMatches(data)) match[0]!];
  final path = Path();
  var index = 0;
  var command = '';
  var x = 0.0;
  var y = 0.0;
  double next() => double.parse(tokens[index++]);

  while (index < tokens.length) {
    if ('MLHVQCAZ'.contains(tokens[index])) command = tokens[index++];
    switch (command) {
      case 'M':
        x = next();
        y = next();
        path.moveTo(x, y);
        // More pairs after M draw lines.
        command = 'L';
      case 'L':
        x = next();
        y = next();
        path.lineTo(x, y);
      case 'H':
        x = next();
        path.lineTo(x, y);
      case 'V':
        y = next();
        path.lineTo(x, y);
      case 'Q':
        final controlX = next();
        final controlY = next();
        x = next();
        y = next();
        path.quadraticBezierTo(controlX, controlY, x, y);
      case 'C':
        final x1 = next();
        final y1 = next();
        final x2 = next();
        final y2 = next();
        x = next();
        y = next();
        path.cubicTo(x1, y1, x2, y2, x, y);
      case 'A':
        final radiusX = next();
        final radiusY = next();
        final rotation = next();
        final largeArc = next() != 0;
        final clockwise = next() != 0;
        x = next();
        y = next();
        path.arcToPoint(
          Offset(x, y),
          radius: Radius.elliptical(radiusX, radiusY),
          rotation: rotation,
          largeArc: largeArc,
          clockwise: clockwise,
        );
      case 'Z':
        path.close();
        command = '';
      default:
        throw FormatException('Unsupported SVG path data', data, index);
    }
  }
  return path;
}
