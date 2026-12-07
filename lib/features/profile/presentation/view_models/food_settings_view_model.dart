import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/profile/di/food_settings_repository_provider.dart';
import 'package:health_force_mockup/features/profile/domain/entities/food_settings.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'food_settings_view_model.g.dart';

/// The food settings and their changes. Each change is stored at once.
@riverpod
class FoodSettingsViewModel extends _$FoodSettingsViewModel {
  @override
  Stream<FoodSettings> build() =>
      ref.watch(foodSettingsRepositoryProvider).watch();

  Future<Result<void>> changeCalories(int kcal) =>
      _change((settings) => settings.withCalories(kcal));

  Future<Result<void>> changeProtein(int grams) =>
      _change((settings) => settings.withProtein(grams));

  Future<Result<void>> changeCarbs(int grams) =>
      _change((settings) => settings.withCarbs(grams));

  Future<Result<void>> changeFat(int grams) =>
      _change((settings) => settings.withFat(grams));

  Future<Result<void>> changeWaterGlasses(int glasses) =>
      _change((settings) => settings.withWaterGlasses(glasses));

  Future<Result<void>> changeGlass(int ml) =>
      _change((settings) => settings.withGlass(ml));

  /// Shows the change at once, so quick taps build on each other, and stores
  /// it. If storing fails, the settings go back to what they were.
  Future<Result<void>> _change(
    FoodSettings Function(FoodSettings settings) change,
  ) async {
    final current = state.value;
    // Nothing to change before the settings are read.
    if (current == null) return const Ok(null);

    final changed = change(current);
    state = AsyncData(changed);
    final result = await ref
        .read(foodSettingsRepositoryProvider)
        .update(changed);
    if (result is Err<void> && ref.mounted) state = AsyncData(current);
    return result;
  }
}
