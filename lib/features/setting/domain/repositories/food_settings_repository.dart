import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/setting/domain/entities/food_settings.dart';

/// Access to the food settings.
abstract interface class FoodSettingsRepository {
  /// The settings now and after every change; [FoodSettings.initial] until
  /// the first change.
  Stream<FoodSettings> watch();

  /// Stores [settings] in place of the current ones.
  Future<Result<void>> update(FoodSettings settings);
}
