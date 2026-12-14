import 'package:drift/drift.dart';
import 'package:gym_force/features/setting/domain/entities/food_settings.dart';
import 'package:gym_force/shared/database/app_database.dart';

/// Turns stored food settings into the domain model.
extension FoodSettingsRowMapper on FoodSettingsRow {
  FoodSettings toDomain() => FoodSettings(
    caloriesKcal: caloriesKcal,
    proteinGrams: proteinGrams,
    carbsGrams: carbsGrams,
    fatGrams: fatGrams,
    waterGlasses: waterGlasses,
    glassMl: glassMl,
  );
}

/// Turns the domain model into the row to store.
extension FoodSettingsToRow on FoodSettings {
  FoodSettingsCompanion toRow({required DateTime updatedAt}) =>
      FoodSettingsCompanion.insert(
        id: const Value(1),
        caloriesKcal: caloriesKcal,
        proteinGrams: proteinGrams,
        carbsGrams: carbsGrams,
        fatGrams: fatGrams,
        waterGlasses: waterGlasses,
        glassMl: glassMl,
        updatedAt: Value(updatedAt),
      );
}
