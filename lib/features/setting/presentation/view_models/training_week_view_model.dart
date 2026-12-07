import 'package:flutter_riverpod/flutter_riverpod.dart'
    show ProviderListenableSelect;
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/setting/di/training_week_repository_provider.dart';
import 'package:health_force_mockup/features/setting/domain/entities/training_week.dart';
import 'package:health_force_mockup/shared/clock/today_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'training_week_view_model.g.dart';

/// The training plan of the current week and its changes. Each change is
/// stored at once; a new week starts with the plan of the last one.
@riverpod
class TrainingWeekViewModel extends _$TrainingWeekViewModel {
  @override
  Stream<TrainingWeek> build() {
    // Read again only when a new week starts, not every day.
    final start = ref.watch(todayProvider.select(TrainingWeek.startOf));
    return ref.watch(trainingWeekRepositoryProvider).watch(start);
  }

  Future<Result<void>> changeTrainingCount(int count) =>
      _change((week) => week.withTrainingCount(count));

  Future<Result<void>> toggleDay(int weekday) =>
      _change((week) => week.withDayToggled(weekday));

  Future<Result<void>> changeStartTime(int weekday, int minuteOfDay) =>
      _change((week) => week.withStartTime(weekday, minuteOfDay));

  /// Shows the change at once, so quick taps build on each other, and stores
  /// it. If storing fails, the plan goes back to what it was.
  Future<Result<void>> _change(
    TrainingWeek Function(TrainingWeek week) change,
  ) async {
    final current = state.value;
    // Nothing to change before the plan is read.
    if (current == null) return const Ok(null);

    final changed = change(current);
    state = AsyncData(changed);
    final result = await ref.read(trainingWeekRepositoryProvider).save(changed);
    if (result is Err<void> && ref.mounted) state = AsyncData(current);
    return result;
  }
}
