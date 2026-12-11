import 'package:health_force_mockup/core/changes/change_queue.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/setting/di/sleep_settings_repository_provider.dart';
import 'package:health_force_mockup/features/setting/domain/entities/sleep_settings.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sleep_settings_view_model.g.dart';

/// The sleep settings and their changes. Each change is shown at once and
/// stored in turn; see [ChangeQueue].
@riverpod
class SleepSettingsViewModel extends _$SleepSettingsViewModel {
  late final _changes = ChangeQueue<SleepSettings>(
    show: (settings) {
      if (ref.mounted) state = AsyncData(settings);
    },
  );

  @override
  Stream<SleepSettings> build() =>
      ref.watch(sleepSettingsRepositoryProvider).watch().map(_changes.read);

  Future<Result<void>> changeGoal(int minutes) =>
      _change((settings) => settings.withGoal(minutes));

  Future<Result<void>> changeFallAsleep(int minutes) =>
      _change((settings) => settings.withFallAsleep(minutes));

  Future<Result<void>> _change(
    SleepSettings Function(SleepSettings settings) change,
  ) {
    final repository = ref.read(sleepSettingsRepositoryProvider);
    return _changes.add(change, store: repository.update);
  }
}
