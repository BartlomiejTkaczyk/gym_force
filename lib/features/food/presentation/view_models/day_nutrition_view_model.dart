import 'package:health_force_mockup/core/changes/change_queue.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/food/di/day_nutrition_repository_provider.dart';
import 'package:health_force_mockup/features/food/domain/entities/day_nutrition.dart';
import 'package:health_force_mockup/features/food/domain/entities/nutrition_amounts.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'day_nutrition_view_model.g.dart';

/// The calories and macros of [date]. A change is shown at once and stored
/// in turn; see [ChangeQueue].
@riverpod
class DayNutritionViewModel extends _$DayNutritionViewModel {
  late final _changes = ChangeQueue<DayNutrition>(
    show: (day) {
      if (ref.mounted) state = AsyncData(day);
    },
  );

  @override
  Stream<DayNutrition> build(DateTime date) => ref
      .watch(dayNutritionRepositoryProvider)
      .watchDay(date)
      .map(_changes.read);

  /// Changes what was eaten: [change] gets the amounts and gives the new
  /// ones, each then kept between 0 and its maximum in [DayNutrition]. It
  /// sets only what the user changed, e.g.
  /// `(eaten) => eaten.withGrams(macro, grams)`.
  Future<Result<void>> changeEaten(
    NutritionAmounts Function(NutritionAmounts eaten) change,
  ) {
    final repository = ref.read(dayNutritionRepositoryProvider);
    return _changes.add(
      (day) => day.withEaten(change(day.eaten)),
      store: (day) => repository.setEaten(date, day.eaten),
    );
  }
}
