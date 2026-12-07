import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/setting/di/sleep_settings_repository_provider.dart';
import 'package:health_force_mockup/features/setting/domain/entities/sleep_settings.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sleep_settings_view_model.g.dart';

/// The sleep settings and their changes. Each change is stored at once.
@riverpod
class SleepSettingsViewModel extends _$SleepSettingsViewModel {
  @override
  Stream<SleepSettings> build() =>
      ref.watch(sleepSettingsRepositoryProvider).watch();

  Future<Result<void>> changeGoal(int minutes) =>
      _change((settings) => settings.withGoal(minutes));

  Future<Result<void>> changeFallAsleep(int minutes) =>
      _change((settings) => settings.withFallAsleep(minutes));

  /// Shows the change at once, so quick taps build on each other, and stores
  /// it. If storing fails, the settings go back to what they were.
  Future<Result<void>> _change(
    SleepSettings Function(SleepSettings settings) change,
  ) async {
    final current = state.value;
    // Nothing to change before the settings are read.
    if (current == null) return const Ok(null);

    final changed = change(current);
    state = AsyncData(changed);
    final result = await ref
        .read(sleepSettingsRepositoryProvider)
        .update(changed);
    if (result is Err<void> && ref.mounted) state = AsyncData(current);
    return result;
  }
}
