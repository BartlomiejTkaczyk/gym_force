import 'package:health_force_mockup/features/food/domain/entities/nutrition_amounts.dart';
import 'package:health_force_mockup/features/food/presentation/tiles/nutrition_tile/nutrition_colors.dart';

/// The grams of each macro, looked up by the Tile's [Macro].
extension MacroAmounts on NutritionAmounts {
  int gramsOf(Macro macro) => switch (macro) {
    Macro.protein => proteinGrams,
    Macro.fat => fatGrams,
    Macro.carbs => carbsGrams,
  };

  NutritionAmounts withGrams(Macro macro, int grams) => switch (macro) {
    Macro.protein => copyWith(proteinGrams: grams),
    Macro.fat => copyWith(fatGrams: grams),
    Macro.carbs => copyWith(carbsGrams: grams),
  };
}
