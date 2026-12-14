import 'package:gym_force/features/sleep/domain/entities/sleep_targets.dart';
import 'package:gym_force/shared/database/app_database.dart';

/// Turns the stored sleep settings into the targets of the nights.
extension SleepSettingsRowMapper on SleepSettingsRow {
  SleepTargets toDomain() =>
      SleepTargets(goalMinutes: goalMinutes, latencyMinutes: fallAsleepMinutes);
}
