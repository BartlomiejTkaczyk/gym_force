import 'package:health_force_mockup/features/training/domain/entities/session_plan.dart';
import 'package:health_force_mockup/features/training/domain/entities/training_session.dart';
import 'package:health_force_mockup/features/training/domain/enums/set_rating.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'training_session_view_model.g.dart';

/// Today's training on the training screen; null until a plan is chosen.
///
/// It is kept only in memory, so it stays while the user looks at Home
/// and is gone when the app closes: nothing about it is stored yet.
@Riverpod(keepAlive: true)
class TrainingSessionViewModel extends _$TrainingSessionViewModel {
  @override
  TrainingSession? build() => null;

  /// Starts the training with [plan], at its first exercise.
  void choose(SessionPlan plan) => state = TrainingSession(
    plan: plan,
    openExerciseId: plan.exercises.firstOrNull?.id,
  );

  void open(String exerciseId) =>
      _change((session) => session.withExerciseOpen(exerciseId));

  /// Saves the result of the set at [index] of the open exercise; the rest
  /// after it starts now.
  void saveSet(int index, {required double weightKg, required int reps}) =>
      _changeOpenLog(
        (log, exercise) => log.withSetSaved(
          index,
          weightKg: weightKg,
          reps: reps,
          now: DateTime.now(),
          restSeconds: exercise.restSeconds,
        ),
      );

  void rate(int index, SetRating rating) =>
      _changeOpenLog((log, _) => log.withRating(index, rating));

  /// Makes the rest after the set at [index] of the open exercise longer
  /// by [seconds], or shorter when they are below zero; it never ends
  /// before now.
  void changeRest(int index, int seconds) => _changeOpenLog((log, _) {
    final rest = log.rests[index];
    if (rest == null) return log;
    final now = DateTime.now();
    final from = rest.endsAt.isAfter(now) ? rest.endsAt : now;
    final endsAt = from.add(Duration(seconds: seconds));
    return log.withRestEnding(index, endsAt.isAfter(now) ? endsAt : now);
  });

  /// Ends the rest after the set at [index] of the open exercise now.
  void skipRest(int index) =>
      _changeOpenLog((log, _) => log.withRestEnding(index, DateTime.now()));

  /// Leaves the training: the next one starts with the choice of a plan.
  void close() => state = null;

  void _change(TrainingSession Function(TrainingSession session) change) {
    final session = state;
    if (session != null) state = change(session);
  }

  void _changeOpenLog(
    ExerciseLog Function(ExerciseLog log, SessionExercise exercise) change,
  ) => _change((session) {
    final exercise = session.openExercise;
    if (exercise == null) return session;
    return session.withLogChanged(exercise, (log) => change(log, exercise));
  });
}
