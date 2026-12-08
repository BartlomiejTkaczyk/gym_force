import 'dart:ui';

final _token = RegExp(r'[MLHVQTCSAZmlhvqtcsaz]|-?(?:\d+\.?\d*|\.\d+)');

/// A [Path] from SVG path data, e.g. `M30 3.6 H47.6 A12.4 12.4 0 0 1 47.6
/// 28.4 Z` or `M13.5 19h23a4.5 4.5 0 0 1 4.5 4.5`.
///
/// Reads the commands M, L, H, V, Q, T, C, S, A and Z, absolute (capital)
/// and relative (small): enough for drawings whose paths are copied from SVG.
Path svgPath(String data) {
  final tokens = [for (final match in _token.allMatches(data)) match[0]!];
  final path = Path();
  var index = 0;
  var command = '';
  var x = 0.0;
  var y = 0.0;
  // Where the current subpath started, for Z.
  var startX = 0.0;
  var startY = 0.0;
  // The last control point, mirrored by S and T.
  double? controlX;
  double? controlY;
  double next() => double.parse(tokens[index++]);
  bool isCommand(String token) => RegExp('[A-Za-z]').hasMatch(token);

  while (index < tokens.length) {
    if (isCommand(tokens[index])) command = tokens[index++];
    final relative = command == command.toLowerCase();
    final baseX = relative ? x : 0.0;
    final baseY = relative ? y : 0.0;
    double? nextControlX;
    double? nextControlY;

    switch (command.toUpperCase()) {
      case 'M':
        x = baseX + next();
        y = baseY + next();
        startX = x;
        startY = y;
        path.moveTo(x, y);
        // More pairs after M draw lines.
        command = relative ? 'l' : 'L';
      case 'L':
        x = baseX + next();
        y = baseY + next();
        path.lineTo(x, y);
      case 'H':
        x = baseX + next();
        path.lineTo(x, y);
      case 'V':
        y = baseY + next();
        path.lineTo(x, y);
      case 'Q':
        final cx = baseX + next();
        final cy = baseY + next();
        x = baseX + next();
        y = baseY + next();
        path.quadraticBezierTo(cx, cy, x, y);
        nextControlX = cx;
        nextControlY = cy;
      case 'T':
        final cx = controlX == null ? x : 2 * x - controlX;
        final cy = controlY == null ? y : 2 * y - controlY;
        x = baseX + next();
        y = baseY + next();
        path.quadraticBezierTo(cx, cy, x, y);
        nextControlX = cx;
        nextControlY = cy;
      case 'C':
        final x1 = baseX + next();
        final y1 = baseY + next();
        final x2 = baseX + next();
        final y2 = baseY + next();
        x = baseX + next();
        y = baseY + next();
        path.cubicTo(x1, y1, x2, y2, x, y);
        nextControlX = x2;
        nextControlY = y2;
      case 'S':
        final x1 = controlX == null ? x : 2 * x - controlX;
        final y1 = controlY == null ? y : 2 * y - controlY;
        final x2 = baseX + next();
        final y2 = baseY + next();
        x = baseX + next();
        y = baseY + next();
        path.cubicTo(x1, y1, x2, y2, x, y);
        nextControlX = x2;
        nextControlY = y2;
      case 'A':
        final radiusX = next();
        final radiusY = next();
        final rotation = next();
        final largeArc = next() != 0;
        final clockwise = next() != 0;
        x = baseX + next();
        y = baseY + next();
        path.arcToPoint(
          Offset(x, y),
          radius: Radius.elliptical(radiusX, radiusY),
          rotation: rotation,
          largeArc: largeArc,
          clockwise: clockwise,
        );
      case 'Z':
        path.close();
        x = startX;
        y = startY;
        command = '';
      default:
        throw FormatException('Unsupported SVG path data', data, index);
    }
    // S follows only C or S, T only Q or T.
    final upper = command.toUpperCase();
    final keepsControl =
        upper == 'Q' || upper == 'T' || upper == 'C' || upper == 'S';
    controlX = keepsControl ? nextControlX : null;
    controlY = keepsControl ? nextControlY : null;
  }
  return path;
}
