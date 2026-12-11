import 'package:drift/drift.dart';
import 'package:health_force_mockup/features/kpi/domain/entities/training_history.dart';
import 'package:health_force_mockup/features/kpi/domain/repositories/training_history_repository.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';
import 'package:health_force_mockup/shared/database/drift_errors.dart';

/// Reads the trainings done and missed from the training logs in the local
/// database.
class DriftTrainingHistoryRepository implements TrainingHistoryRepository {
  const DriftTrainingHistoryRepository(this._database);

  final AppDatabase _database;

  @override
  Stream<TrainingHistory> watch() {
    final logs = _database.trainingLogs;
    final sets = _database.trainingSetsLog;
    final exercises = _database.planExercises;
    final plans = _database.trainingPlans;

    // One row per saved set; a training without any still has one row.
    final query =
        _database.select(logs).join([
            leftOuterJoin(sets, sets.trainingLogId.equalsExp(logs.id)),
            leftOuterJoin(exercises, exercises.id.equalsExp(sets.exerciseId)),
            leftOuterJoin(plans, plans.id.equalsExp(exercises.planId)),
          ])
          ..where(logs.status.isIn(const ['done', 'missed']))
          ..orderBy([
            OrderingTerm.asc(logs.trainingDate),
            OrderingTerm.asc(logs.id),
            OrderingTerm.asc(exercises.position),
            OrderingTerm.asc(sets.position),
          ]);

    return query
        .watch()
        .map(
          (rows) => TrainingHistory(
            trainings: _trainingsOf(rows),
            planFocus: {
              for (final row in rows)
                if (row.readTableOrNull(plans) case final plan?
                    when plan.focus.trim().isNotEmpty)
                  plan.id: plan.focus,
            },
          ),
        )
        .mapDriftErrors();
  }

  /// Groups the rows, sorted by training, exercise and set, into trainings.
  List<LoggedTraining> _trainingsOf(List<TypedResult> rows) {
    final logs = _database.trainingLogs;
    final sets = _database.trainingSetsLog;
    final exercises = _database.planExercises;

    final trainings = <LoggedTraining>[];
    String? logId;
    var logExercises = <LoggedExercise>[];
    String? exerciseId;
    var exerciseSets = <LoggedSet>[];

    for (final row in rows) {
      final log = row.readTable(logs);
      if (log.id != logId) {
        logId = log.id;
        logExercises = [];
        exerciseId = null;
        trainings.add(
          LoggedTraining(
            date: log.trainingDate,
            planId: log.planId,
            isMissed: log.status == 'missed',
            exercises: logExercises,
          ),
        );
      }

      final set = row.readTableOrNull(sets);
      final exercise = row.readTableOrNull(exercises);
      if (set == null || exercise == null) continue;
      if (exercise.id != exerciseId) {
        exerciseId = exercise.id;
        exerciseSets = [];
        logExercises.add(
          LoggedExercise(
            id: exercise.id,
            name: exercise.name,
            planId: exercise.planId,
            position: exercise.position,
            sets: exerciseSets,
          ),
        );
      }
      exerciseSets.add(LoggedSet(weightGrams: set.weightGrams, reps: set.reps));
    }
    return trainings;
  }
}
