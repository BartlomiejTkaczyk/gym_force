import 'dart:ui';

import 'package:health_force_mockup/shared/day_areas/day_area.dart';

/// How a Pebble moves.
enum PebbleMotionKind {
  /// Small, slow waves along the edge.
  calm,

  /// Bigger waves travelling around the edge, with a circling sheen.
  flow,

  /// An angular, slowly turning stone with a torn edge.
  frayed,
}

/// How a Pebble looks in one status: its colours and its motion.
///
/// Colour never stands alone: the caption repeats the status with an icon and
/// a label.
class PebbleLook {
  const PebbleLook._({
    required this.body,
    required this.shade,
    required this.ink,
    required this.motion,
    this.lapSeconds = 36,
    this.split = false,
  });

  /// The look of a Pebble whose Area has [status].
  factory PebbleLook.of(DayAreaStatus status) => switch (status) {
    DayAreaStatus.none => _none,
    DayAreaStatus.todo => _todo,
    DayAreaStatus.active => _active,
    DayAreaStatus.done => _done,
    DayAreaStatus.postponed => _postponed,
    DayAreaStatus.missed => _missed,
  };

  static const _none = PebbleLook._(
    body: Color(0xFFE3E3DA),
    shade: Color(0xFFC1C3B6),
    ink: Color(0xFF54594B),
    motion: PebbleMotionKind.calm,
  );

  static const _todo = PebbleLook._(
    body: Color(0xFFFFDAB7),
    shade: Color(0xFFEEA273),
    ink: Color(0xFF733818),
    motion: PebbleMotionKind.frayed,
    lapSeconds: 72,
  );

  static const _active = PebbleLook._(
    body: Color(0xFFC8DCD5),
    shade: Color(0xFF84A59A),
    ink: Color(0xFF2E5148),
    motion: PebbleMotionKind.flow,
  );

  static const _done = PebbleLook._(
    body: Color(0xFFDCE8CA),
    shade: Color(0xFFA5BB8C),
    ink: Color(0xFF405736),
    motion: PebbleMotionKind.calm,
  );

  static const _postponed = PebbleLook._(
    body: Color(0xFFF0DFB1),
    shade: Color(0xFFCBA85D),
    ink: Color(0xFF664D18),
    motion: PebbleMotionKind.frayed,
    lapSeconds: 54,
    split: true,
  );

  static const _missed = PebbleLook._(
    body: Color(0xFFF0B5A5),
    shade: Color(0xFFC67763),
    ink: Color(0xFF702F24),
    motion: PebbleMotionKind.frayed,
  );

  /// Body of the stone.
  final Color body;

  /// Its shadow side.
  final Color shade;

  /// Icon on the stone and the status text.
  final Color ink;

  final PebbleMotionKind motion;

  /// Seconds per turn of a frayed stone.
  final double lapSeconds;

  /// Whether the stone is split in two: half the "needs action" apricot, half
  /// the "not done" red.
  final bool split;
}
