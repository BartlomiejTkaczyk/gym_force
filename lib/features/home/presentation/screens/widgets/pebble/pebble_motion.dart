import 'dart:math' as math;
import 'dart:ui';

import 'package:health_force_mockup/features/home/presentation/screens/widgets/pebble/pebble_look.dart';

const _tau = 2 * math.pi;

/// The outline of the smooth stone: a box 100 units wide with four elliptical
/// corners, like the CSS border-radius `a (100-a) b (100-b) / c d (100-d)
/// (100-c)` for the values `[a, b, c, d]`.
const pebbleShape = [48.0, 46.0, 58.0, 46.0];

/// Outlines of the angular stone. It flows from one to the next.
const _angularShapes = [
  [40.0, 34.0, 64.0, 36.0],
  [62.0, 66.0, 40.0, 64.0],
  [46.0, 30.0, 58.0, 32.0],
];
const _secondsPerAngularShape = 6.0;

/// Number of bulges each of the four waves makes around the edge.
const pebbleWaveCounts = [4.0, 3.0, 5.0, 4.0];

/// Size of each wave, in units of the box.
const _waveSizes = [1.2, 0.9, 0.9, 0.6];

/// Seconds the flowing waves and the sheen take to go around the stone.
const _flowLapSeconds = 7.0;

/// How much bigger the flowing waves are than the calm ones.
const _flowStrength = 2.4;

/// Seconds per turn of the line that splits a stone in two colours.
const _splitLapSeconds = 50.0;

/// Fineness of the torn edge, in cycles per unit. It slowly swims around
/// this value.
const _tearFrequency = 0.0666;
const _tearFrequencySwim = 0.0148;

/// What to draw for one moment of a Pebble's motion.
///
/// Lengths are in units of the box 100 units wide, angles in radians.
class PebbleFrame {
  const PebbleFrame({
    required this.tint,
    required this.shade,
    required this.calmWaves,
    required this.calmShifts,
    required this.flowWaves,
    required this.flowShifts,
    required this.angular,
    required this.angularShape,
    required this.spin,
    required this.flow,
    required this.sheen,
    required this.split,
    required this.splitAngle,
    required this.tearFrequency,
  });

  /// Body of the stone.
  final Color tint;

  /// Its shadow side.
  final Color shade;

  /// Size of each calm wave and how far it has travelled around the edge.
  final List<double> calmWaves;
  final List<double> calmShifts;

  /// The same for the flowing waves.
  final List<double> flowWaves;
  final List<double> flowShifts;

  /// 0 = smooth stone, 1 = angular stone with a torn edge.
  final double angular;

  /// Outline of the angular stone, in the form of [pebbleShape].
  final List<double> angularShape;

  /// Turn of the angular stone.
  final double spin;

  /// Strength of the circling sheen, from 0 to 1.
  final double flow;

  /// Centre of the sheen, as a fraction of the box.
  final Offset sheen;

  /// 0 = one colour, 1 = split in two colours.
  final double split;

  /// Turn of the line between the two colours.
  final double splitAngle;

  /// Fineness of the torn edge, in cycles per unit.
  final double tearFrequency;
}

/// The motion of one Pebble.
///
/// Every Pebble gets its own random waves and timing, so no two move alike.
class PebbleMotion {
  PebbleMotion(PebbleLook look, {math.Random? random})
    : this._(look, random ?? math.Random());

  PebbleMotion._(this._look, math.Random random)
    : _blend = _Blend.of(_look),
      _calmWaves = [
        for (var i = 0; i < _waveSizes.length; i++)
          _Wave.swaying(pebbleWaveCounts[i], _waveSizes[i], random),
      ],
      _flowWaves = [
        for (var i = 0; i < _waveSizes.length; i++)
          _Wave.travelling(pebbleWaveCounts[i], _waveSizes[i], random),
      ],
      _calmClock = random.nextDouble() * 100,
      _flowClock = random.nextDouble() * 100,
      _shapeClock =
          random.nextDouble() * _secondsPerAngularShape * _angularShapes.length,
      _tearClock = random.nextDouble() * 100,
      _spin = random.nextDouble() * _tau,
      _splitAngle = random.nextDouble() * _tau,
      _sheenPhase = random.nextDouble() * _tau;

  final List<_Wave> _calmWaves;
  final List<_Wave> _flowWaves;
  final double _sheenPhase;

  PebbleLook _look;

  /// What is drawn now. While the look is changing, a mix of the old and the
  /// new one.
  _Blend _blend;
  _Blend? _changeFrom;
  double _changeSeconds = 0;
  double _changeElapsed = 0;

  double _calmClock;
  double _flowClock;
  double _shapeClock;
  double _tearClock;
  double _spin;
  double _splitAngle;

  /// Whether the Pebble is still easing into the look set by [moveTo].
  bool get isChanging => _changeFrom != null;

  /// Sets the look the Pebble is heading for. It eases there over [seconds],
  /// so the shape never jumps; zero changes it at once.
  void moveTo(PebbleLook look, {required double seconds}) {
    if (identical(look, _look)) return;
    _look = look;
    if (seconds <= 0) {
      _blend = _Blend.of(look);
      _changeFrom = null;
      return;
    }
    _changeFrom = _blend;
    _changeSeconds = seconds;
    _changeElapsed = 0;
  }

  /// Moves on by [seconds] and returns what to draw.
  ///
  /// A [frozen] Pebble stands still; it only finishes a change of look.
  PebbleFrame step(double seconds, {bool frozen = false}) {
    final changeFrom = _changeFrom;
    if (changeFrom != null) {
      _changeElapsed += seconds;
      final progress = math.min(1.0, _changeElapsed / _changeSeconds);
      _blend = _Blend.lerp(changeFrom, _Blend.of(_look), _easeInOut(progress));
      if (progress == 1) _changeFrom = null;
    }

    final time = frozen ? 0.0 : seconds;
    _calmClock += time;
    _flowClock += time;
    _shapeClock += time;
    _tearClock += time;
    _spin = (_spin + time * _tau / _look.lapSeconds) % _tau;
    _splitAngle = (_splitAngle + time * _tau / _splitLapSeconds) % _tau;

    final calmStrength = 1 - _blend.flow;
    final flowStrength = _blend.flow * _flowStrength;
    // The sheen circles together with the flowing waves.
    final sheenAngle = _sheenPhase + _flowClock * _tau / _flowLapSeconds;

    return PebbleFrame(
      tint: _blend.tint,
      shade: _blend.shade,
      calmWaves: [
        for (final wave in _calmWaves) calmStrength * wave.sizeAt(_calmClock),
      ],
      calmShifts: [for (final wave in _calmWaves) wave.shiftAt(_calmClock)],
      flowWaves: [
        for (final wave in _flowWaves) flowStrength * wave.sizeAt(_flowClock),
      ],
      flowShifts: [for (final wave in _flowWaves) wave.shiftAt(_flowClock)],
      angular: _blend.angular,
      angularShape: _angularShapeAt(_shapeClock),
      spin: _spin,
      flow: _blend.flow,
      sheen: Offset(
        0.5 + 0.2 * math.cos(sheenAngle),
        0.5 + 0.2 * math.sin(sheenAngle),
      ),
      split: _blend.split,
      splitAngle: _splitAngle,
      tearFrequency:
          _tearFrequency + _tearFrequencySwim * math.sin(_tearClock / 3),
    );
  }
}

/// The part of a look that eases when the look changes.
class _Blend {
  const _Blend({
    required this.angular,
    required this.flow,
    required this.split,
    required this.tint,
    required this.shade,
  });

  factory _Blend.of(PebbleLook look) => _Blend(
    angular: look.motion == PebbleMotionKind.frayed ? 1 : 0,
    flow: look.motion == PebbleMotionKind.flow ? 1 : 0,
    split: look.split ? 1 : 0,
    tint: look.body,
    shade: look.shade,
  );

  factory _Blend.lerp(_Blend from, _Blend to, double t) => _Blend(
    angular: lerpDouble(from.angular, to.angular, t)!,
    flow: lerpDouble(from.flow, to.flow, t)!,
    split: lerpDouble(from.split, to.split, t)!,
    tint: Color.lerp(from.tint, to.tint, t)!,
    shade: Color.lerp(from.shade, to.shade, t)!,
  );

  final double angular;
  final double flow;
  final double split;
  final Color tint;
  final Color shade;
}

/// One wave along the edge of the stone.
class _Wave {
  /// A wave of the calm stone: it drifts slowly and sways back and forth.
  _Wave.swaying(this.count, this.size, math.Random random)
    : phase = random.nextDouble() * _tau,
      drift = _between(random, 0.08, 0.2) * (random.nextBool() ? 1 : -1),
      sway = 1.1,
      swaySpeed = _between(random, 0.15, 0.35),
      swayPhase = random.nextDouble() * _tau,
      grow = _between(random, 0.1, 0.25),
      growPhase = random.nextDouble() * _tau;

  /// A wave of the flowing stone: it travels clockwise, about one lap in
  /// [_flowLapSeconds], without swaying back.
  _Wave.travelling(this.count, this.size, math.Random random)
    : phase = random.nextDouble() * _tau,
      drift = -count * _tau / _flowLapSeconds * _between(random, 0.85, 1.15),
      sway = 0,
      swaySpeed = 0,
      swayPhase = 0,
      grow = _between(random, 0.1, 0.25),
      growPhase = random.nextDouble() * _tau;

  final double count;
  final double size;
  final double phase;
  final double drift;
  final double sway;
  final double swaySpeed;
  final double swayPhase;
  final double grow;
  final double growPhase;

  /// The wave slowly grows and shrinks.
  double sizeAt(double time) =>
      size * (0.6 + 0.4 * math.sin(time * grow + growPhase));

  double shiftAt(double time) =>
      (phase + drift * time + sway * math.sin(time * swaySpeed + swayPhase)) %
      _tau;
}

double _between(math.Random random, double min, double max) =>
    min + random.nextDouble() * (max - min);

double _easeInOut(double t) => 0.5 - 0.5 * math.cos(math.pi * t);

/// The angular outline at [time]: the shapes flow into each other, one after
/// another.
List<double> _angularShapeAt(double time) {
  final step = (time / _secondsPerAngularShape) % _angularShapes.length;
  final index = step.floor();
  final from = _angularShapes[index];
  final to = _angularShapes[(index + 1) % _angularShapes.length];
  final t = _easeInOut(step - index);
  return [
    for (var i = 0; i < from.length; i++) from[i] + (to[i] - from[i]) * t,
  ];
}
