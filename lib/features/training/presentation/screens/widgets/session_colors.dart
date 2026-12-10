import 'dart:ui';

import 'package:health_force_mockup/features/training/domain/enums/set_rating.dart';

/// The colours of a rating: [mark] for its dot and icon, [light] and [ink]
/// for the chosen one.
typedef RatingColors = ({Color mark, Color light, Color ink});

/// Colours of the training screen.
abstract final class SessionColors {
  /// A finished exercise.
  static const doneLight = Color(0xFFDCE8CA);
  static const doneDark = Color(0xFF405736);

  /// The film slide, from its top left corner.
  static const filmFrom = Color(0xFF465146);

  /// Grey for Prosta, sage for Odpowiednia, brick red for Za ciężka.
  static RatingColors ofRating(SetRating rating) => switch (rating) {
    SetRating.easy => (
      mark: const Color(0xFF838779),
      light: const Color(0xFFEAEAE3),
      ink: const Color(0xFF54594B),
    ),
    SetRating.right => (
      mark: const Color(0xFF648573),
      light: const Color(0xFFE2EADD),
      ink: const Color(0xFF405C49),
    ),
    SetRating.hard => (
      mark: const Color(0xFFB3614C),
      light: const Color(0xFFF5E1D9),
      ink: const Color(0xFF873E2F),
    ),
  };
}

/// The name of a rating, as shown and read out.
String ratingLabel(SetRating rating) => switch (rating) {
  SetRating.easy => 'Prosta',
  SetRating.right => 'Odpowiednia',
  SetRating.hard => 'Za ciężka',
};
