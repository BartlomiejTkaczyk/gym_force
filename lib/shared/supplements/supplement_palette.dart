import 'dart:ui';

import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/supplements/supplement_color.dart';
import 'package:gym_force/shared/supplements/supplement_shape.dart';

/// The tones of a supplement colour: [light] for glow and tints, [base] for
/// the supplement itself, [deep] for its shading.
typedef SupplementTones = ({Color light, Color base, Color deep});

/// How a supplement colour is shown and named.
extension SupplementColorLook on SupplementColor {
  /// The colour's name, e.g. "Fioletowy".
  String label(AppLocalizations l10n) => switch (this) {
    SupplementColor.violet => l10n.supplementColorViolet,
    SupplementColor.fuchsia => l10n.supplementColorFuchsia,
    SupplementColor.rose => l10n.supplementColorRose,
    SupplementColor.orange => l10n.supplementColorOrange,
    SupplementColor.amber => l10n.supplementColorAmber,
    SupplementColor.green => l10n.supplementColorGreen,
    SupplementColor.teal => l10n.supplementColorTeal,
    SupplementColor.sky => l10n.supplementColorSky,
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
  /// The shape's name, e.g. "Kapsułka".
  String label(AppLocalizations l10n) => switch (this) {
    SupplementShape.capsule => l10n.supplementShapeCapsule,
    SupplementShape.softgel => l10n.supplementShapeSoftgel,
    SupplementShape.tablet => l10n.supplementShapeTablet,
    SupplementShape.caplet => l10n.supplementShapeCaplet,
    SupplementShape.gummy => l10n.supplementShapeGummy,
    SupplementShape.scoop => l10n.supplementShapeScoop,
    SupplementShape.drop => l10n.supplementShapeDrop,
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
