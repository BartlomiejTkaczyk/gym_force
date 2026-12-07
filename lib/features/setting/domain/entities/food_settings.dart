import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_force_mockup/core/values/stepped_range.dart';

part 'food_settings.freezed.dart';

/// The user's daily food goals and how much water they want to drink.
@freezed
abstract class FoodSettings with _$FoodSettings {
  const factory FoodSettings({
    required int caloriesKcal,
    required int proteinGrams,
    required int carbsGrams,
    required int fatGrams,
    required int waterGlasses,
    required int glassMl,
  }) = _FoodSettings;

  const FoodSettings._();

  /// The settings until the user changes them.
  static const initial = FoodSettings(
    caloriesKcal: 2200,
    proteinGrams: 140,
    carbsGrams: 250,
    fatGrams: 70,
    waterGlasses: 8,
    glassMl: 250,
  );

  static const caloriesRange = SteppedRange(min: 1, max: 10000);

  /// The range of protein, carbs and fat alike.
  static const macroRange = SteppedRange(min: 1, max: 1000);

  static const waterGlassesRange = SteppedRange(min: 1, max: 16);

  /// 100 to 1000 ml, in 50 ml steps.
  static const glassRange = SteppedRange(min: 100, max: 1000, step: 50);

  /// The water to drink in a day.
  int get waterMl => waterGlasses * glassMl;

  /// The settings with a new calorie goal, kept in [caloriesRange].
  FoodSettings withCalories(int kcal) =>
      copyWith(caloriesKcal: caloriesRange.clamp(kcal));

  /// The settings with a new protein goal, kept in [macroRange].
  FoodSettings withProtein(int grams) =>
      copyWith(proteinGrams: macroRange.clamp(grams));

  /// The settings with a new carbs goal, kept in [macroRange].
  FoodSettings withCarbs(int grams) =>
      copyWith(carbsGrams: macroRange.clamp(grams));

  /// The settings with a new fat goal, kept in [macroRange].
  FoodSettings withFat(int grams) =>
      copyWith(fatGrams: macroRange.clamp(grams));

  /// The settings with a new number of glasses, kept in [waterGlassesRange].
  FoodSettings withWaterGlasses(int glasses) =>
      copyWith(waterGlasses: waterGlassesRange.clamp(glasses));

  /// The settings with a new size of one glass, kept in [glassRange].
  FoodSettings withGlass(int ml) => copyWith(glassMl: glassRange.clamp(ml));
}
