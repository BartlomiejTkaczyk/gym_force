import 'package:health_force_mockup/core/errors/app_error.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/training/di/week_plan_repository_provider.dart';
import 'package:health_force_mockup/features/training/domain/entities/week_plan.dart';
import 'package:health_force_mockup/features/training/domain/enums/week_training_status.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'week_plan_view_model.g.dart';

/// The trainings of the week starting on [weekStart] and their changes.
/// Each change is shown at once and stored; if storing fails, the week is
/// shown as it is stored.
@riverpod
class WeekPlanViewModel extends _$WeekPlanViewModel {
  /// The week as the repository gave it last.
  WeekPlan? _stored;

  @override
  Stream<WeekPlan> build(DateTime weekStart) => ref
      .watch(weekPlanRepositoryProvider)
      .watchWeek(weekStart)
      .map((plan) => _stored = plan);

  /// Sets the training on [weekday] back to planned, or to done or missed.
  Future<Result<void>> setStatus(int weekday, WeekTrainingStatus status) =>
      _change(
        (plan) => plan.withStatus(
          weekday,
          status,
          DateTime.now(),
          newLogId: const Uuid().v4(),
        ),
      );

  /// Puts the training on [from] on [to]; null stands for a training
  /// without a day in [from], and for taking its day away in [to].
  Future<Result<void>> put({required int? from, required int? to}) =>
      _change((plan) => plan.withTrainingPut(from: from, to: to));

  /// Starts the training on [weekday] now.
  Future<Result<void>> start(int weekday) => _change(
    (plan) => plan.withTrainingStarted(
      weekday,
      DateTime.now(),
      newLogId: const Uuid().v4(),
    ),
  );

  /// Shows the week changed by [change] and stores the change. Called
  /// before the week is read, it waits for the week first; when the week
  /// cannot be read, it gives the error and changes nothing.
  Future<Result<void>> _change(WeekPlan Function(WeekPlan plan) change) async {
    final WeekPlan current;
    switch (await _read()) {
      case Ok(:final value):
        current = value;
      case Err(:final error):
        return Err(error);
    }

    final changed = change(current);
    if (changed == current) return const Ok(null);
    state = AsyncData(changed);
    final result = await ref
        .read(weekPlanRepositoryProvider)
        .save(changed, previous: current);
    // Back to the week as stored, not as shown before the change: that may
    // hold a change of another call that was not stored either.
    if (result is Err<void> && ref.mounted) {
      if (_stored case final stored?) state = AsyncData(stored);
    }
    return result;
  }

  /// The week on screen, or else the first one read.
  Future<Result<WeekPlan>> _read() async {
    if (state.value case final plan?) return Ok(plan);
    try {
      return Ok(await future);
    } on AppError catch (error) {
      return Err(error);
    }
  }
}
