import 'package:health_force_mockup/core/errors/app_error.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/training/di/training_session_repository_provider.dart';
import 'package:health_force_mockup/features/training/domain/entities/session_plan.dart';
import 'package:health_force_mockup/features/training/domain/entities/training_session.dart';
import 'package:health_force_mockup/features/training/domain/enums/set_rating.dart';
import 'package:health_force_mockup/features/training/domain/repositories/training_session_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'training_session_view_model.g.dart';

/// The training on [date] on the training screen; null until a plan is
/// chosen for it. Each change in it is shown at once and stored; if
/// storing fails, the training is shown as it is stored.
///
/// A change to a set names its exercise: the exercise open may be another
/// one by the time the change comes, e.g. from a dialog left open.
@riverpod
class TrainingSessionViewModel extends _$TrainingSessionViewModel {
  /// The training as the repository gave it last.
  TrainingSession? _stored;

  @override
  Stream<TrainingSession?> build(DateTime date) => ref
      .watch(trainingSessionRepositoryProvider)
      .watchSession(date)
      .map((session) => _stored = session);

  /// Goes on with the training with [plan], at its first exercise. It is
  /// shown once stored, as read back with the earlier trainings of its
  /// exercises.
  Future<Result<void>> choose(SessionPlan plan) =>
      _repository.choosePlan(date, plan);

  Future<Result<void>> open(String exerciseId) => _change(
    (session) => session.withExerciseOpen(exerciseId),
    store: (session) => _repository.saveOpenExercise(session.id, exerciseId),
  );

  /// Saves the result of the set at [index] of the exercise [exerciseId];
  /// the rest after it starts now.
  Future<Result<void>> saveSet(
    String exerciseId,
    int index, {
    required double weightKg,
    required int reps,
  }) {
    final now = DateTime.now();
    return _changeLog(
      exerciseId,
      (log, exercise) => log.withSetSaved(
        index,
        weightKg: weightKg,
        reps: reps,
        now: now,
        restSeconds: exercise.restSeconds,
      ),
      store: (sessionId, log) => _repository.saveSet(
        sessionId,
        exerciseId,
        index,
        weightKg: weightKg,
        reps: reps,
        savedAt: now,
        restEndsAt: log.rests.elementAtOrNull(index)?.endsAt,
      ),
    );
  }

  Future<Result<void>> rate(String exerciseId, int index, SetRating rating) =>
      _changeLog(
        exerciseId,
        (log, _) => log.withRating(index, rating),
        store: (sessionId, _) =>
            _repository.saveRating(sessionId, exerciseId, index, rating),
      );

  /// Makes the rest after the set at [index] of the exercise [exerciseId]
  /// longer by [seconds], or shorter when they are below zero; it never
  /// ends before now.
  Future<Result<void>> changeRest(String exerciseId, int index, int seconds) {
    final now = DateTime.now();
    return _changeRestEnd(exerciseId, index, (rest) {
      final from = rest.endsAt.isAfter(now) ? rest.endsAt : now;
      final endsAt = from.add(Duration(seconds: seconds));
      return endsAt.isAfter(now) ? endsAt : now;
    });
  }

  /// Ends the rest after the set at [index] of the exercise [exerciseId]
  /// now.
  Future<Result<void>> skipRest(String exerciseId, int index) {
    final now = DateTime.now();
    return _changeRestEnd(exerciseId, index, (_) => now);
  }

  TrainingSessionRepository get _repository =>
      ref.read(trainingSessionRepositoryProvider);

  /// Shows the training changed by [change] and stores the change with
  /// [store]. A conflict when no plan is chosen: there is nothing to change.
  Future<Result<void>> _change(
    TrainingSession Function(TrainingSession session) change, {
    required Future<Result<void>> Function(TrainingSession session) store,
  }) async {
    final current = state.value;
    if (current == null) return const Err(ConflictError());

    final changed = change(current);
    if (changed == current) return const Ok(null);
    state = AsyncData(changed);
    final result = await store(changed);
    // Back to the training as stored, not as shown before the change: that
    // may hold a change of another call that was not stored either.
    if (result is Err<void> && ref.mounted) state = AsyncData(_stored);
    return result;
  }

  /// Changes what was done in the exercise [exerciseId] and stores it with
  /// [store], which gets the id of the session and the log changed. A
  /// conflict when the plan has no such exercise.
  Future<Result<void>> _changeLog(
    String exerciseId,
    ExerciseLog Function(ExerciseLog log, SessionExercise exercise) change, {
    required Future<Result<void>> Function(String sessionId, ExerciseLog log)
    store,
  }) {
    final exercise = state.value?.plan.exercises
        .where((exercise) => exercise.id == exerciseId)
        .firstOrNull;
    if (exercise == null) return Future.value(const Err(ConflictError()));
    return _change(
      (session) =>
          session.withLogChanged(exercise, (log) => change(log, exercise)),
      store: (session) => store(session.id, session.logOf(exercise)),
    );
  }

  /// Moves the end of the rest after the set at [index] of the exercise
  /// [exerciseId] to what [endOf] gives for it. A set without a rest
  /// started stays as it is.
  Future<Result<void>> _changeRestEnd(
    String exerciseId,
    int index,
    DateTime Function(SetRest rest) endOf,
  ) => _changeLog(
    exerciseId,
    (log, _) => switch (log.rests.elementAtOrNull(index)) {
      final rest? => log.withRestEnding(index, endOf(rest)),
      null => log,
    },
    // Called only for a log changed, so the rest is there.
    store: (sessionId, log) => _repository.saveRestEnd(
      sessionId,
      exerciseId,
      index,
      log.rests[index]!.endsAt,
    ),
  );
}
