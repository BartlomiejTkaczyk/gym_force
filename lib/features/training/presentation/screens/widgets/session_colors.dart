import 'dart:ui';

import 'package:health_force_mockup/features/training/domain/enums/set_rating.dart';

/// The colours of a rating: [mark] for its dot and icon, [light] and [ink]
/// for the chosen one.
typedef RatingColors = ({Color mark, Color light, Color ink});

/// Colours of the training screen.
abstract final class SessionColors {
  /// A finished exercise.
  static const doneLight = Color(0xFFC8DFCF);
  static const doneDark = Color(0xFF365C43);

  /// The film slide, from its top left corner.
  static const filmFrom = Color(0xFF1F2560);

  /// Grey for Prosta, blue for Odpowiednia, red for Za ciężka.
  static RatingColors ofRating(SetRating rating) => switch (rating) {
    SetRating.easy => (
      mark: const Color(0xFF8E95A3),
      light: const Color(0xFFECEEF2),
      ink: const Color(0xFF4B5263),
    ),
    SetRating.right => (
      mark: const Color(0xFF3B82F6),
      light: const Color(0xFFDCE8FE),
      ink: const Color(0xFF1D4ED8),
    ),
    SetRating.hard => (
      mark: const Color(0xFFE5484D),
      light: const Color(0xFFFDE4E3),
      ink: const Color(0xFFB51D14),
    ),
  };
}

/// The name of a rating, as shown and read out.
String ratingLabel(SetRating rating) => switch (rating) {
  SetRating.easy => 'Prosta',
  SetRating.right => 'Odpowiednia',
  SetRating.hard => 'Za ciężka',
};
