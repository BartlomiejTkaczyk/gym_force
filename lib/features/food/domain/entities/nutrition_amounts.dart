import 'package:freezed_annotation/freezed_annotation.dart';

part 'nutrition_amounts.freezed.dart';

/// Calories and the grams of each macro: what was eaten in a day, or the
/// goal for one.
@freezed
abstract class NutritionAmounts with _$NutritionAmounts {
  const factory NutritionAmounts({
    required int caloriesKcal,
    required int proteinGrams,
    required int carbsGrams,
    required int fatGrams,
  }) = _NutritionAmounts;

  /// Nothing at all.
  static const none = NutritionAmounts(
    caloriesKcal: 0,
    proteinGrams: 0,
    carbsGrams: 0,
    fatGrams: 0,
  );
}
