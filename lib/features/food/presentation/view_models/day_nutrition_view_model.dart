import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/food/di/day_nutrition_repository_provider.dart';
import 'package:health_force_mockup/features/food/domain/entities/day_nutrition.dart';
import 'package:health_force_mockup/features/food/domain/entities/nutrition_amounts.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'day_nutrition_view_model.g.dart';

/// The calories and macros of [date]. A change is shown at once and stored;
/// if storing fails, it is taken back.
@riverpod
class DayNutritionViewModel extends _$DayNutritionViewModel {
  @override
  Stream<DayNutrition> build(DateTime date) =>
      ref.watch(dayNutritionRepositoryProvider).watchDay(date);

  /// Changes what was eaten: [change] gets the amounts as they are now and
  /// gives the new ones, each then kept between 0 and its maximum in
  /// [DayNutrition].
  Future<Result<void>> changeEaten(
    NutritionAmounts Function(NutritionAmounts eaten) change,
  ) async {
    final current = state.value;
    if (current == null) return const Ok(null);

    final changed = current.withEaten(change(current.eaten));
    if (changed == current) return const Ok(null);
    state = AsyncData(changed);
    final result = await ref
        .read(dayNutritionRepositoryProvider)
        .setEaten(date, changed.eaten);
    if (result is Err && ref.mounted) state = AsyncData(current);
    return result;
  }
}
