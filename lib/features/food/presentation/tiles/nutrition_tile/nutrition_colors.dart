import 'dart:ui';

import 'package:health_force_mockup/features/food/presentation/tiles/nutrition_tile/food_art.dart';

/// A macro on "Kalorie i makro": its name, its colour, the pale colour of
/// its track, and the food that stands for it on the plate.
///
/// The two yellows are close on purpose, so no arc goes by colour alone:
/// each stands right above its number and its name.
enum Macro {
  protein('Białko', Color(0xFF608778), Color(0xFFDFEBE2), Food.fish),
  fat('Tłuszcze', Color(0xFFDABA73), Color(0xFFF5EFDF), Food.butter),
  carbs('Węglowodany', Color(0xFFB58941), Color(0xFFF0E5D1), Food.bread);

  const Macro(this.label, this.color, this.soft, this.food);

  final String label;
  final Color color;
  final Color soft;
  final Food food;
}

/// The calories in orange, and the pale orange of their track.
abstract final class CaloriesColors {
  static const ring = Color(0xFFD96931);
  static const soft = Color(0xFFF8E9DA);
}
