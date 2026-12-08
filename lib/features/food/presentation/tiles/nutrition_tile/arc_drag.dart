import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// The value under a finger on an arc slider: [share] of the way along it
/// (0–1) turned into a value from 0 to [max] in steps of [step].
int valueAt(double share, int max, int step) =>
    ((share.clamp(0.0, 1.0) * max / step).round() * step).clamp(0, max);

/// How far along a full ring starting [startDegrees] clockwise from the top
/// [point] lies, 0–1, seen from [center]. Near the start it keeps to the end
/// the finger came from, so the value does not jump from full to empty.
double ringShareAt(
  Offset point,
  Offset center,
  double startDegrees,
  double previous,
) {
  final delta = point - center;
  final degrees = (math.atan2(delta.dx, -delta.dy) * 180 / math.pi + 360) % 360;
  final share = ((degrees - startDegrees) % 360 + 360) % 360 / 360;
  if (previous > 0.75 && share < 0.25) return 1;
  if (previous < 0.25 && share > 0.75) return 0;
  return share;
}

/// How far along a half circle from its left end over the top to its right
/// end [point] lies, 0–1, seen from [center] (the middle of its bottom).
double halfCircleShareAt(Offset point, Offset center) {
  final delta = point - center;
  if (delta.dy > 0) return delta.dx < 0 ? 0 : 1;
  final length = delta.distance;
  if (length == 0) return 0;
  return math.acos((-delta.dx / length).clamp(-1.0, 1.0)) / math.pi;
}
