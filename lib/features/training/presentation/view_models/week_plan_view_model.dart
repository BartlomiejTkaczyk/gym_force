import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/training/di/week_plan_repository_provider.dart';
import 'package:health_force_mockup/features/training/domain/entities/week_plan.dart';
import 'package:health_force_mockup/features/training/domain/enums/week_training_status.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'week_plan_view_model.g.dart';

/// The trainings of the week starting on [weekStart] and their changes.
/// Each change is shown at once and stored; if storing fails, it is taken
/// back.
@riverpod
class WeekPlanViewModel extends _$WeekPlanViewModel {
  @override
  Stream<WeekPlan> build(DateTime weekStart) =>
      ref.watch(weekPlanRepositoryProvider).watchWeek(weekStart);

  /// Sets the training on [weekday] back to planned, or to done or missed.
  Future<Result<void>> setStatus(int weekday, WeekTrainingStatus status) =>
      _change((plan) => plan.withStatus(weekday, status, DateTime.now()));

  /// Puts the training on [from] on [to]; null stands for a training
  /// without a day in [from], and for taking its day away in [to].
  Future<Result<void>> put({required int? from, required int? to}) =>
      _change((plan) => plan.withTrainingPut(from: from, to: to));

  /// Starts the training on [weekday] now.
  Future<Result<void>> start(int weekday) =>
      _change((plan) => plan.withTrainingStarted(weekday, DateTime.now()));

  Future<Result<void>> _change(WeekPlan Function(WeekPlan plan) change) async {
    final current = state.value;
    // Nothing to change before the week is read.
    if (current == null) return const Ok(null);

    final changed = change(current);
    if (changed == current) return const Ok(null);
    state = AsyncData(changed);
    final result = await ref.read(weekPlanRepositoryProvider).save(changed);
    if (result is Err<void> && ref.mounted) state = AsyncData(current);
    return result;
  }
}
