import 'package:drift/drift.dart';
import 'package:health_force_mockup/features/setting/domain/entities/sleep_settings.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';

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
