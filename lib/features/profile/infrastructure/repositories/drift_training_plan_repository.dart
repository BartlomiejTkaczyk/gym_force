import 'package:drift/drift.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/profile/domain/entities/training_plan.dart';
import 'package:health_force_mockup/features/profile/domain/repositories/training_plan_repository.dart';
import 'package:health_force_mockup/features/profile/infrastructure/mappers/training_plan_row_mapper.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';
import 'package:health_force_mockup/shared/database/drift_errors.dart';

/// Keeps the training plans in the local database.
class DriftTrainingPlanRepository implements TrainingPlanRepository {
  const DriftTrainingPlanRepository(this._database);

  final AppDatabase _database;

  @override
  Stream<TrainingPlan> watch(TrainingPlanId id) {
    final plans = _database.trainingPlans;
    final exercises = _database.planExercises;
    final query =
        _database.select(plans).join([
            leftOuterJoin(exercises, exercises.planId.equalsExp(plans.id)),
          ])
          ..where(plans.id.equals(id.letter))
          ..orderBy([OrderingTerm.asc(exercises.position)]);

    return query.watch().map((rows) {
      if (rows.isEmpty) return TrainingPlan.empty(id);
      return rows.first.readTable(plans).toDomain(id, [
        for (final row in rows) ?row.readTableOrNull(exercises),
      ]);
    }).mapDriftErrors();
  }

  @override
  Future<Result<void>> save(TrainingPlan plan) => runDrift(
    () => _database.transaction(() async {
      final now = DateTime.now();
      final exercises = _database.planExercises;
      await _database
          .into(_database.trainingPlans)
          .insertOnConflictUpdate(plan.toRow(updatedAt: now));
      // Updated in place, not replaced, so what belongs to an exercise stays.
      await (_database.delete(exercises)..where(
            (exercise) =>
                exercise.planId.equals(plan.id.letter) &
                exercise.id.isNotIn([
                  for (final exercise in plan.exercises) exercise.id,
                ]),
          ))
          .go();
      await _database.batch(
        (batch) => batch.insertAllOnConflictUpdate(
          exercises,
          plan.toExerciseRows(updatedAt: now),
        ),
      );
    }),
  );
}
