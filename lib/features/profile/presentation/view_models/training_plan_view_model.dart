import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/profile/di/training_plan_repository_provider.dart';
import 'package:health_force_mockup/features/profile/domain/entities/training_plan.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'training_plan_view_model.g.dart';

/// The training plan [id] and its changes. Each change is stored at once.
@riverpod
class TrainingPlanViewModel extends _$TrainingPlanViewModel {
  @override
  Stream<TrainingPlan> build(TrainingPlanId id) =>
      ref.watch(trainingPlanRepositoryProvider).watch(id);

  Future<Result<void>> changeFocus(String focus) =>
      _change((plan) => plan.withFocus(focus));

  /// Adds a new exercise at the end of the plan. Gives back its id at once,
  /// so it can be opened while it is stored.
  ({String id, Future<Result<void>> saved}) addExercise() {
    final id = const Uuid().v4();
    return (
      id: id,
      saved: _change((plan) => plan.withExerciseAdded(PlanExercise.added(id))),
    );
  }

  /// Changes the exercise [exerciseId] by [change], e.g.
  /// `(exercise) => exercise.withSets(4)`.
  Future<Result<void>> changeExercise(
    String exerciseId,
    PlanExercise Function(PlanExercise exercise) change,
  ) => _change((plan) => plan.withExerciseChanged(exerciseId, change));

  /// Moves the exercise [exerciseId] [by] places, -1 up and 1 down.
  Future<Result<void>> moveExercise(String exerciseId, int by) =>
      _change((plan) => plan.withExerciseMoved(exerciseId, by));

  Future<Result<void>> removeExercise(String exerciseId) =>
      _change((plan) => plan.withExerciseRemoved(exerciseId));

  /// Shows the change at once, so quick taps and typing build on each other,
  /// and stores it. If storing fails, the plan goes back to what it was.
  Future<Result<void>> _change(
    TrainingPlan Function(TrainingPlan plan) change,
  ) async {
    final current = state.value;
    // Nothing to change before the plan is read.
    if (current == null) return const Ok(null);

    final changed = change(current);
    state = AsyncData(changed);
    final result = await ref.read(trainingPlanRepositoryProvider).save(changed);
    if (result is Err<void> && ref.mounted) state = AsyncData(current);
    return result;
  }
}
