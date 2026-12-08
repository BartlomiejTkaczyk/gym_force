import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/food/domain/entities/day_nutrition.dart';
import 'package:health_force_mockup/features/food/domain/entities/nutrition_amounts.dart';

/// The calories and macros of a day: what was eaten and the goal from the
/// settings.
abstract interface class DayNutritionRepository {
  /// The calories and macros of [date], now and after every change.
  Stream<DayNutrition> watchDay(DateTime date);

  /// Stores [eaten] as what was eaten on [date].
  Future<Result<void>> setEaten(DateTime date, NutritionAmounts eaten);
}
