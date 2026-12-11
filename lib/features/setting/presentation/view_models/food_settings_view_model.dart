import 'package:health_force_mockup/core/changes/change_queue.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/setting/di/food_settings_repository_provider.dart';
import 'package:health_force_mockup/features/setting/domain/entities/food_settings.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'food_settings_view_model.g.dart';

/// The food settings and their changes. Each change is shown at once and
/// stored in turn; see [ChangeQueue].
@riverpod
class FoodSettingsViewModel extends _$FoodSettingsViewModel {
  late final _changes = ChangeQueue<FoodSettings>(
    show: (settings) {
      if (ref.mounted) state = AsyncData(settings);
    },
  );

  @override
  Stream<FoodSettings> build() =>
      ref.watch(foodSettingsRepositoryProvider).watch().map(_changes.read);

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

  Future<Result<void>> _change(
    FoodSettings Function(FoodSettings settings) change,
  ) {
    final repository = ref.read(foodSettingsRepositoryProvider);
    return _changes.add(change, store: repository.update);
  }
}
