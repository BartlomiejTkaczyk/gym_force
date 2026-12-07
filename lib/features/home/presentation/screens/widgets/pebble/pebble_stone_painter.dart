import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:health_force_mockup/features/home/presentation/screens/widgets/pebble/pebble_look.dart';
import 'package:health_force_mockup/features/home/presentation/screens/widgets/pebble/pebble_motion.dart';
import 'package:health_force_mockup/shared/day_areas/day_area.dart';

/// The shader that draws the stone of one Pebble; see `pebble_stone.frag`.
///
/// Every Pebble on screen needs its own, because each has its own inputs.
class PebbleStoneShader {
  PebbleStoneShader(ui.FragmentProgram program)
    : _shader = program.fragmentShader();

  /// The compiled program, shared by all Pebbles.
  static final Future<ui.FragmentProgram>
  program = ui.FragmentProgram.fromAsset(
    'lib/features/home/presentation/screens/widgets/pebble/pebble_stone.frag',
  );

  final ui.FragmentShader _shader;

  late final _size = _shader.getUniformFloat('uSize');
  late final _pixelRatio = _shader.getUniformFloat('uPixelRatio');
  late final _tint = _shader.getUniformVec3('uTint');
  late final _shade = _shader.getUniformVec3('uShade');
  late final _shape = _shader.getUniformVec4('uShape');
  late final _waveCounts = _shader.getUniformVec4('uWaveCounts');
  late final _calmWaves = _shader.getUniformVec4('uCalmWaves');
  late final _calmShifts = _shader.getUniformVec4('uCalmShifts');
  late final _flowWaves = _shader.getUniformVec4('uFlowWaves');
  late final _flowShifts = _shader.getUniformVec4('uFlowShifts');
  late final _angular = _shader.getUniformFloat('uAngular');
  late final _angularShape = _shader.getUniformVec4('uAngularShape');
  late final _spin = _shader.getUniformFloat('uSpin');
  late final _flow = _shader.getUniformFloat('uFlow');
  late final _sheen = _shader.getUniformVec2('uSheen');
  late final _split = _shader.getUniformFloat('uSplit');
  late final _splitFrom = _shader.getUniformVec3('uSplitFrom');
  late final _splitTo = _shader.getUniformVec3('uSplitTo');
  late final _splitAngle = _shader.getUniformFloat('uSplitAngle');
  late final _tearFrequency = _shader.getUniformFloat('uTearFrequency');
  late final _seed = _shader.getUniformVec2('uSeed');

  /// Draws the stone into the square of [size] at the origin of [canvas].
  ///
  /// [seed], from 0 to 1, gives the stone its own torn edge.
  void paint(
    Canvas canvas,
    double size, {
    required PebbleFrame frame,
    required double seed,
    required double pixelRatio,
  }) {
    _size.set(size);
    _pixelRatio.set(pixelRatio);
    _tint.setColor(frame.tint);
    _shade.setColor(frame.shade);
    _shape.setAll(pebbleShape);
    _waveCounts.setAll(pebbleWaveCounts);
    _calmWaves.setAll(frame.calmWaves);
    _calmShifts.setAll(frame.calmShifts);
    _flowWaves.setAll(frame.flowWaves);
    _flowShifts.setAll(frame.flowShifts);
    _angular.set(frame.angular);
    _angularShape.setAll(frame.angularShape);
    _spin.set(frame.spin);
    _flow.set(frame.flow);
    _sheen.set(frame.sheen.dx, frame.sheen.dy);
    _split.set(frame.split);
    _splitFrom.setColor(PebbleLook.of(DayAreaStatus.todo).body);
    _splitTo.setColor(PebbleLook.of(DayAreaStatus.missed).body);
    _splitAngle.set(frame.splitAngle);
    _tearFrequency.set(frame.tearFrequency);
    _seed.set(seed * 100, seed * 61);

    // The torn edge and the shadow reach beyond the square.
    final area = (Offset.zero & Size.square(size)).inflate(size * 0.25);
    canvas.drawRect(area, Paint()..shader = _shader);
  }

  void dispose() => _shader.dispose();
}

/// Paints the stone of a Pebble and repaints it whenever [frame] changes.
class PebbleStonePainter extends CustomPainter {
  PebbleStonePainter({
    required this.shader,
    required this.frame,
    required this.seed,
    required this.pixelRatio,
  }) : super(repaint: frame);

  final PebbleStoneShader shader;
  final ValueListenable<PebbleFrame> frame;
  final double seed;
  final double pixelRatio;

  @override
  void paint(Canvas canvas, Size size) => shader.paint(
    canvas,
    size.shortestSide,
    frame: frame.value,
    seed: seed,
    pixelRatio: pixelRatio,
  );

  @override
  bool shouldRepaint(PebbleStonePainter oldDelegate) =>
      shader != oldDelegate.shader ||
      frame != oldDelegate.frame ||
      seed != oldDelegate.seed ||
      pixelRatio != oldDelegate.pixelRatio;
}

extension on ui.UniformVec3Slot {
  void setColor(Color color) => set(color.r, color.g, color.b);
}

extension on ui.UniformVec4Slot {
  void setAll(List<double> values) =>
      set(values[0], values[1], values[2], values[3]);
}
