import 'package:health_force_mockup/features/training/domain/entities/session_plan.dart';
import 'package:health_force_mockup/features/training/domain/entities/training_session.dart';
import 'package:health_force_mockup/features/training/domain/enums/set_rating.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';

/// Turns a stored exercise of a plan into one of the training screen.
extension PlanExerciseRowToSession on PlanExerciseRow {
  SessionExercise toSessionExercise({
    required List<SessionPhoto> photos,
    required List<PastExercise> history,
  }) => SessionExercise(
    id: id,
    name: name,
    sets: sets,
    reps: reps,
    steps: [
      for (final line in howTo.split('\n'))
        if (line.trim().isNotEmpty) line.trim(),
    ],
    videoUrl: videoUrl,
    restSeconds: restSeconds,
    photos: photos,
    history: history,
  );
}

/// Turns a stored set into one of an earlier training.
extension TrainingSetsLogRowMapper on TrainingSetsLogRow {
  PastSet toPastSet() => PastSet(
    weightKg: weightGrams / 1000,
    reps: reps,
    rating: _ratingOf(rating),
  );
}

/// Turns the stored sets of one exercise into what was done in it.
extension TrainingSetsLogRowsMapper on List<TrainingSetsLogRow> {
  /// One set for each place up to the last one saved; a place without a
  /// row is a set still to do.
  ExerciseLog toLog() {
    final count = isEmpty
        ? 0
        : map((row) => row.position).reduce((a, b) => a > b ? a : b) + 1;
    final sets = List.filled(count, const LoggedSet());
    final rests = List<SetRest?>.filled(count, null);
    for (final row in this) {
      sets[row.position] = LoggedSet(
        weightKg: row.weightGrams / 1000,
        reps: row.reps,
        rating: _ratingOf(row.rating),
        savedAt: row.savedAt,
      );
      if (row.restEndsAt case final endsAt?) {
        rests[row.position] = SetRest(startedAt: row.savedAt, endsAt: endsAt);
      }
    }
    return ExerciseLog(sets: sets, rests: rests);
  }
}

/// Turns the log of a training with a plan chosen into its session.
extension TrainingLogRowToSession on TrainingLogRow {
  /// The session of [plan], with [setsByExercise] as what was done in each
  /// exercise.
  TrainingSession toSession({
    required SessionPlan plan,
    required Map<String, List<TrainingSetsLogRow>> setsByExercise,
  }) => TrainingSession(
    id: id,
    plan: plan,
    openExerciseId: openExerciseId,
    logs: {
      for (final MapEntry(key: exerciseId, value: rows)
          in setsByExercise.entries)
        exerciseId: rows.toLog(),
    },
  );
}

SetRating? _ratingOf(String? name) =>
    name == null ? null : SetRating.values.asNameMap()[name];
