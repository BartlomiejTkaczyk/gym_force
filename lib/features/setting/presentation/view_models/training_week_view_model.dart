import 'package:flutter_riverpod/flutter_riverpod.dart'
    show ProviderListenableSelect;
import 'package:health_force_mockup/core/changes/change_queue.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/setting/di/training_week_repository_provider.dart';
import 'package:health_force_mockup/features/setting/domain/entities/training_week.dart';
import 'package:health_force_mockup/shared/clock/today_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'training_week_view_model.g.dart';

/// The training plan of the current week and its changes. Each change is
/// shown at once and stored in turn, see [ChangeQueue]; a new week starts
/// with the plan of the last one.
@riverpod
class TrainingWeekViewModel extends _$TrainingWeekViewModel {
  late final _changes = ChangeQueue<TrainingWeek>(
    show: (week) {
      if (ref.mounted) state = AsyncData(week);
    },
  );

  @override
  Stream<TrainingWeek> build() {
    // Read again only when a new week starts, not every day.
    final start = ref.watch(todayProvider.select(TrainingWeek.startOf));
    return ref
        .watch(trainingWeekRepositoryProvider)
        .watch(start)
        .map(_changes.read);
  }

  Future<Result<void>> changeTrainingCount(int count) =>
      _change((week) => week.withTrainingCount(count));

  /// Adds a training on [weekday], or takes it away, as the user sees the
  /// week now.
  Future<Result<void>> toggleDay(int weekday) {
    final week = state.value;
    if (week == null) return Future.value(const Ok(null));

    final on = !week.days.any((day) => day.weekday == weekday);
    return _change((week) => week.withDay(weekday, on: on));
  }

  Future<Result<void>> changeStartTime(int weekday, int minuteOfDay) =>
      _change((week) => week.withStartTime(weekday, minuteOfDay));

  Future<Result<void>> _change(
    TrainingWeek Function(TrainingWeek week) change,
  ) {
    final repository = ref.read(trainingWeekRepositoryProvider);
    return _changes.add(change, store: repository.save);
  }
}
