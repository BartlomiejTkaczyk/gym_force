import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_force_mockup/features/food/domain/entities/nutrition_amounts.dart';

part 'day_nutrition.freezed.dart';

/// The calories and macros of one day: what was eaten and the goal.
@freezed
abstract class DayNutrition with _$DayNutrition {
  const factory DayNutrition({
    required NutritionAmounts eaten,
    required NutritionAmounts goal,
  }) = _DayNutrition;

  const DayNutrition._();

  /// The goal until the food settings are first changed.
  static const initialGoal = NutritionAmounts(
    caloriesKcal: 2200,
    proteinGrams: 140,
    carbsGrams: 250,
    fatGrams: 70,
  );

  /// The most calories one day can hold.
  static const maxKcal = 10000;

  /// The most grams of one macro one day can hold.
  static const maxGrams = 1000;

  /// Whether the calories eaten are on target: from 90% to 110% of the goal.
  /// Eating far past the goal is not on target either.
  bool get caloriesOnTarget =>
      eaten.caloriesKcal * 10 >= goal.caloriesKcal * 9 &&
      eaten.caloriesKcal * 10 <= goal.caloriesKcal * 11;

  /// The day with [amounts] eaten, each kept between 0 and its maximum.
  DayNutrition withEaten(NutritionAmounts amounts) => copyWith(
    eaten: NutritionAmounts(
      caloriesKcal: amounts.caloriesKcal.clamp(0, maxKcal),
      proteinGrams: amounts.proteinGrams.clamp(0, maxGrams),
      carbsGrams: amounts.carbsGrams.clamp(0, maxGrams),
      fatGrams: amounts.fatGrams.clamp(0, maxGrams),
    ),
  );
}
