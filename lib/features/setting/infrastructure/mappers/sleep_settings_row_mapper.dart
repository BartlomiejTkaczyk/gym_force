import 'package:drift/drift.dart';
import 'package:gym_force/features/setting/domain/entities/sleep_settings.dart';
import 'package:gym_force/shared/database/app_database.dart';

/// Turns stored sleep settings into the domain model.
extension SleepSettingsRowMapper on SleepSettingsRow {
  SleepSettings toDomain() => SleepSettings(
    goalMinutes: goalMinutes,
    fallAsleepMinutes: fallAsleepMinutes,
  );
}

/// Turns the domain model into the row to store.
extension SleepSettingsToRow on SleepSettings {
  SleepSettingsCompanion toRow({required DateTime updatedAt}) =>
      SleepSettingsCompanion.insert(
        id: const Value(1),
        goalMinutes: goalMinutes,
        fallAsleepMinutes: fallAsleepMinutes,
        updatedAt: Value(updatedAt),
      );
}
