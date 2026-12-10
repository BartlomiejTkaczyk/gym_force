import 'dart:ui';

import 'package:health_force_mockup/shared/supplements/supplement_color.dart';
import 'package:health_force_mockup/shared/supplements/supplement_shape.dart';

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
      light: const Color(0xFFE7DFEB),
      base: const Color(0xFF94829C),
      deep: const Color(0xFF63526D),
    ),
    SupplementColor.fuchsia => (
      light: const Color(0xFFEEDFE7),
      base: const Color(0xFFA47591),
      deep: const Color(0xFF76485F),
    ),
    SupplementColor.rose => (
      light: const Color(0xFFF4DCD3),
      base: const Color(0xFFBD7968),
      deep: const Color(0xFF853F32),
    ),
    SupplementColor.orange => (
      light: const Color(0xFFF8E3CF),
      base: const Color(0xFFCA8458),
      deep: const Color(0xFF914320),
    ),
    SupplementColor.amber => (
      light: const Color(0xFFF2E7C7),
      base: const Color(0xFFB7954D),
      deep: const Color(0xFF725821),
    ),
    SupplementColor.green => (
      light: const Color(0xFFE2EADD),
      base: const Color(0xFF829B72),
      deep: const Color(0xFF48604A),
    ),
    SupplementColor.teal => (
      light: const Color(0xFFD5E7DF),
      base: const Color(0xFF6D9D90),
      deep: const Color(0xFF38665D),
    ),
    SupplementColor.sky => (
      light: const Color(0xFFDCE6E9),
      base: const Color(0xFF7796A7),
      deep: const Color(0xFF425F75),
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
