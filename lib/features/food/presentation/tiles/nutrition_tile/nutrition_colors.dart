import 'dart:ui';

import 'package:health_force_mockup/features/food/presentation/tiles/nutrition_tile/food_art.dart';

/// A macro on "Kalorie i makro": its name, its colour, the pale colour of
/// its track, and the food that stands for it on the plate.
///
/// The two yellows are close on purpose, so no arc goes by colour alone:
/// each stands right above its number and its name.
enum Macro {
  protein('Białko', Color(0xFF3B8FD9), Color(0xFFD9E9F8), Food.fish),
  fat('Tłuszcze', Color(0xFFEFD066), Color(0xFFF7F0DA), Food.butter),
  carbs('Węglowodany', Color(0xFFD9A81A), Color(0xFFF8EDC9), Food.bread);

  const Macro(this.label, this.color, this.soft, this.food);

  final String label;
  final Color color;
  final Color soft;
  final Food food;
}

/// The calories in orange, and the pale orange of their track.
abstract final class CaloriesColors {
  static const ring = Color(0xFFF2702E);
  static const soft = Color(0xFFFDE0CF);
}
