import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gym_force/features/training/domain/entities/session_plan.dart';
import 'package:gym_force/features/training/domain/enums/set_rating.dart';

part 'training_session.freezed.dart';

/// A set of today's training: empty until its result is saved.
@freezed
abstract class LoggedSet with _$LoggedSet {
  const factory LoggedSet({
    double? weightKg,
    int? reps,

    /// How it felt; null until the user says.
    SetRating? rating,

    /// When its result was saved.
    DateTime? savedAt,
  }) = _LoggedSet;

  const LoggedSet._();

  /// Whether its result is saved.
  bool get isDone => reps != null;
}

/// The rest after a set, from when the set was saved.
@freezed
abstract class SetRest with _$SetRest {
  const factory SetRest({
    required DateTime startedAt,
    required DateTime endsAt,
  }) = _SetRest;

  const SetRest._();

  /// Whether it is still going on at [now].
  bool isGoingOn(DateTime now) => now.isBefore(endsAt);

  /// How long it took, or is to take.
  Duration get length => endsAt.difference(startedAt);
}

/// A rest of a training: the exercise it is in and the index of the set it
/// follows.
typedef SessionRest = ({SessionExercise exercise, int index, SetRest rest});

/// What was done today in one exercise.
@freezed
abstract class ExerciseLog with _$ExerciseLog {
  const factory ExerciseLog({
    /// One per set of the plan.
    required List<LoggedSet> sets,

    /// The rest after each set but the last; null until it starts.
    required List<SetRest?> rests,
  }) = _ExerciseLog;

  const ExerciseLog._();

  /// Nothing done yet in an exercise of [setCount] sets.
  factory ExerciseLog.empty(int setCount) =>
      const ExerciseLog(sets: [], rests: []).fittedTo(setCount);

  /// The log with [setCount] sets, e.g. after sets were added to the plan:
  /// sets beyond it are dropped, missing ones are added empty.
  ExerciseLog fittedTo(int setCount) {
    if (sets.length == setCount && rests.length == setCount - 1) return this;
    return copyWith(
      sets: [
        for (var index = 0; index < setCount; index++)
          index < sets.length ? sets[index] : const LoggedSet(),
      ],
      rests: [
        for (var index = 0; index < setCount - 1; index++)
          index < rests.length ? rests[index] : null,
      ],
    );
  }

  int get doneCount => sets.where((set) => set.isDone).length;

  int get leftCount => sets.length - doneCount;

  bool get isFinished => leftCount == 0;

  /// The set whose rest is going on at [now]; null when none is.
  int? restingAfter(DateTime now) {
    final index = rests.indexWhere((rest) => rest?.isGoingOn(now) ?? false);
    return index == -1 ? null : index;
  }

  /// The first set without a result; null when all are done.
  int? get nextSet {
    final index = sets.indexWhere((set) => !set.isDone);
    return index == -1 ? null : index;
  }

  /// The log with the result of the set at [index] saved at [now]. The
  /// rest after it, if there is one, starts then and takes [restSeconds].
  ExerciseLog withSetSaved(
    int index, {
    required double weightKg,
    required int reps,
    required DateTime now,
    required int restSeconds,
  }) => copyWith(
    sets: [
      for (final (at, set) in sets.indexed)
        at == index
            ? set.copyWith(weightKg: weightKg, reps: reps, savedAt: now)
            : set,
    ],
    rests: [
      for (final (at, rest) in rests.indexed)
        at == index
            ? SetRest(
                startedAt: now,
                endsAt: now.add(Duration(seconds: restSeconds)),
              )
            : rest,
    ],
  );

  /// The log with the rest after the set at [index] ending at [endsAt].
  ExerciseLog withRestEnding(int index, DateTime endsAt) => copyWith(
    rests: [
      for (final (at, rest) in rests.indexed)
        at == index ? rest?.copyWith(endsAt: endsAt) : rest,
    ],
  );

  ExerciseLog withRating(int index, SetRating rating) => copyWith(
    sets: [
      for (final (at, set) in sets.indexed)
        at == index ? set.copyWith(rating: rating) : set,
    ],
  );
}

/// A training on the training screen: the plan chosen, the exercise open
/// and what was done in each exercise.
@freezed
abstract class TrainingSession with _$TrainingSession {
  const factory TrainingSession({
    /// The id of the training's log, under which it is kept.
    required String id,
    required SessionPlan plan,

    /// The exercise shown; the first one when it is not in the plan.
    String? openExerciseId,

    /// By exercise id; an exercise without one has nothing done yet.
    @Default({}) Map<String, ExerciseLog> logs,
  }) = _TrainingSession;

  const TrainingSession._();

  /// The weight and repetitions a set starts at when nothing else is known.
  static const defaultStart = (weightKg: 20.0, reps: 10);

  /// The place of the open exercise in the plan; 0 for a plan without
  /// exercises.
  int get openIndex {
    final index = plan.exercises.indexWhere(
      (exercise) => exercise.id == openExerciseId,
    );
    return index == -1 ? 0 : index;
  }

  /// Null for a plan without exercises.
  SessionExercise? get openExercise =>
      plan.exercises.isEmpty ? null : plan.exercises[openIndex];

  ExerciseLog logOf(SessionExercise exercise) =>
      (logs[exercise.id] ?? ExerciseLog.empty(exercise.sets)).fittedTo(
        exercise.sets,
      );

  /// The rest started last in the whole training; null before the first
  /// one.
  SessionRest? get lastRest {
    SessionRest? last;
    for (final exercise in plan.exercises) {
      for (final (index, rest) in logOf(exercise).rests.indexed) {
        if (rest == null) continue;
        if (last == null || rest.startedAt.isAfter(last.rest.startedAt)) {
          last = (exercise: exercise, index: index, rest: rest);
        }
      }
    }
    return last;
  }

  /// The sets of the whole training still without a result.
  int get setsLeft => plan.exercises.fold(
    0,
    (left, exercise) => left + logOf(exercise).leftCount,
  );

  /// The next exercise with sets left, looking after the open one first;
  /// null when every other exercise is finished.
  SessionExercise? get nextExercise {
    final exercises = plan.exercises;
    final open = openIndex;
    return [
      ...exercises.skip(open + 1),
      ...exercises.take(open),
    ].where((exercise) => !logOf(exercise).isFinished).firstOrNull;
  }

  /// Where the result of the set at [index] of [exercise] starts: the set
  /// done before it today, or else the same set last time, or else
  /// [defaultStart].
  ({double weightKg, int reps}) startOf(SessionExercise exercise, int index) {
    final previous = index > 0 ? logOf(exercise).sets[index - 1] : null;
    if (previous case LoggedSet(:final weightKg?, :final reps?)) {
      return (weightKg: weightKg, reps: reps);
    }
    if (exercise.lastTimeSet(index) case final last?) {
      return (weightKg: last.weightKg, reps: last.reps);
    }
    return defaultStart;
  }

  TrainingSession withExerciseOpen(String exerciseId) =>
      copyWith(openExerciseId: exerciseId);

  /// The session with the log of [exercise] changed by [change].
  TrainingSession withLogChanged(
    SessionExercise exercise,
    ExerciseLog Function(ExerciseLog log) change,
  ) => copyWith(logs: {...logs, exercise.id: change(logOf(exercise))});
}
