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
    body: Color(0xFFE4E6EA),
    shade: Color(0xFFBFC3CB),
    ink: Color(0xFF5B6271),
    motion: PebbleMotionKind.calm,
  );

  static const _todo = PebbleLook._(
    body: Color(0xFFF3E3A3),
    shade: Color(0xFFD6B24A),
    ink: Color(0xFF64490C),
    motion: PebbleMotionKind.frayed,
    lapSeconds: 72,
  );

  static const _active = PebbleLook._(
    body: Color(0xFFD8C8EA),
    shade: Color(0xFFA991C0),
    ink: Color(0xFF59406D),
    motion: PebbleMotionKind.flow,
  );

  static const _done = PebbleLook._(
    body: Color(0xFFC8DFCF),
    shade: Color(0xFF94B89F),
    ink: Color(0xFF365C43),
    motion: PebbleMotionKind.calm,
  );

  static const _postponed = PebbleLook._(
    body: Color(0xFFF6CDA4),
    shade: Color(0xFFDE8F4E),
    ink: Color(0xFF67351A),
    motion: PebbleMotionKind.frayed,
    lapSeconds: 54,
    split: true,
  );

  static const _missed = PebbleLook._(
    body: Color(0xFFEE5E52),
    shade: Color(0xFFB51D14),
    ink: Color(0xFF4D0A06),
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

  /// Whether the stone is split in two: half the "needs action" yellow, half
  /// the "not done" red.
  final bool split;
}
