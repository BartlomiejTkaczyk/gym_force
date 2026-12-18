import 'dart:ui';

import 'package:gym_force/features/food/presentation/tiles/nutrition_tile/food_art.dart';
import 'package:gym_force/shared/l10n/l10n.dart';

/// A macro on the calories Tile: its name, its colour, the pale colour of
/// its track, and the food that stands for it on the plate.
///
/// The two yellows are close on purpose, so no arc goes by colour alone:
/// each stands right above its number and its name.
enum Macro {
  protein(Color(0xFF608778), Color(0xFFDFEBE2), Food.fish),
  fat(Color(0xFFDABA73), Color(0xFFF5EFDF), Food.butter),
  carbs(Color(0xFFB58941), Color(0xFFF0E5D1), Food.bread);

  const Macro(this.color, this.soft, this.food);

  final Color color;
  final Color soft;
  final Food food;

  /// The macro's name in the language of [l10n].
  String label(AppLocalizations l10n) => switch (this) {
    protein => l10n.foodMacroProtein,
    fat => l10n.foodMacroFat,
    carbs => l10n.foodMacroCarbs,
  };
}

/// The calories in orange, and the pale orange of their track.
abstract final class CaloriesColors {
  static const ring = Color(0xFFD96931);
  static const soft = Color(0xFFF8E9DA);
}
