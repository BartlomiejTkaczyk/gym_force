import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/profile/domain/entities/sleep_settings.dart';

/// Access to the sleep settings.
abstract interface class SleepSettingsRepository {
  /// The settings now and after every change; [SleepSettings.initial] until
  /// the first change.
  Stream<SleepSettings> watch();

  /// Stores [settings] in place of the current ones.
  Future<Result<void>> update(SleepSettings settings);
}
