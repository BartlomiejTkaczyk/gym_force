import 'dart:ui';

import 'package:health_force_mockup/features/setting/domain/enums/supplement_color.dart';
import 'package:health_force_mockup/features/setting/domain/enums/supplement_shape.dart';

/// The tones of a supplement colour: [light] for glow and tints, [base] for
/// the supplement itself, [deep] for its shading.
typedef SupplementTones = ({Color light, Color base, Color deep});

/// How a supplement colour is shown and named.
extension SupplementColorLook on SupplementColor {
  String get label => switch (this) {
    SupplementColor.violet => 'Fioletowy',
    SupplementColor.fuchsia => 'Purpurowy',
    SupplementColor.rose => 'Czerwony',
    SupplementColor.orange => 'Pomarańczowy',
    SupplementColor.amber => 'Żółty',
    SupplementColor.green => 'Zielony',
    SupplementColor.teal => 'Morski',
    SupplementColor.sky => 'Niebieski',
  };

  SupplementTones get tones => switch (this) {
    SupplementColor.violet => (
      light: const Color(0xFFDDD6FE),
      base: const Color(0xFF8B5CF6),
      deep: const Color(0xFF6D28D9),
    ),
    SupplementColor.fuchsia => (
      light: const Color(0xFFF5D0FE),
      base: const Color(0xFFD946EF),
      deep: const Color(0xFFA21CAF),
    ),
    SupplementColor.rose => (
      light: const Color(0xFFFECDD3),
      base: const Color(0xFFF43F5E),
      deep: const Color(0xFFBE123C),
    ),
    SupplementColor.orange => (
      light: const Color(0xFFFED7AA),
      base: const Color(0xFFF97316),
      deep: const Color(0xFFC2410C),
    ),
    SupplementColor.amber => (
      light: const Color(0xFFFDE68A),
      base: const Color(0xFFF59E0B),
      deep: const Color(0xFFB45309),
    ),
    SupplementColor.green => (
      light: const Color(0xFFBBF7D0),
      base: const Color(0xFF22C55E),
      deep: const Color(0xFF15803D),
    ),
    SupplementColor.teal => (
      light: const Color(0xFF99F6E4),
      base: const Color(0xFF14B8A6),
      deep: const Color(0xFF0F766E),
    ),
    SupplementColor.sky => (
      light: const Color(0xFFBAE6FD),
      base: const Color(0xFF0EA5E9),
      deep: const Color(0xFF0369A1),
    ),
  };
}

/// How a supplement shape is named and turned.
extension SupplementShapeLook on SupplementShape {
  String get label => switch (this) {
    SupplementShape.capsule => 'Kapsułka',
    SupplementShape.softgel => 'Kapsułka miękka',
    SupplementShape.tablet => 'Tabletka',
    SupplementShape.caplet => 'Tabletka podłużna',
    SupplementShape.gummy => 'Żelek',
    SupplementShape.scoop => 'Proszek',
    SupplementShape.drop => 'Krople',
  };

  /// How far the supplement's own picture is turned, in degrees.
  double get tilt => switch (this) {
    SupplementShape.capsule => -32,
    SupplementShape.softgel => -26,
    SupplementShape.tablet => -16,
    SupplementShape.caplet => -26,
    SupplementShape.gummy => 10,
    SupplementShape.scoop => -14,
    SupplementShape.drop => 12,
  };

  /// How far the shape is turned as one of the shapes to choose, in degrees.
  double get optionTilt => switch (this) {
    SupplementShape.capsule => -16,
    SupplementShape.softgel => -12,
    SupplementShape.tablet => -6,
    SupplementShape.caplet => -12,
    SupplementShape.gummy => -4,
    SupplementShape.scoop => -4,
    SupplementShape.drop => 0,
  };
}
