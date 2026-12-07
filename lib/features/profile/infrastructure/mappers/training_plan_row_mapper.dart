import 'package:drift/drift.dart';
import 'package:health_force_mockup/features/profile/domain/entities/training_plan.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';

/// Turns a stored plan into the domain model.
extension TrainingPlanRowMapper on TrainingPlanRow {
  /// The plan with its [exercises], already in their order.
  TrainingPlan toDomain(TrainingPlanId id, List<PlanExerciseRow> exercises) =>
      TrainingPlan(
        id: id,
        focus: focus,
        exercises: [for (final exercise in exercises) exercise.toDomain()],
      );
}

extension PlanExerciseRowMapper on PlanExerciseRow {
  PlanExercise toDomain() => PlanExercise(
    id: id,
    name: name,
    sets: sets,
    reps: reps,
    howTo: howTo,
    videoUrl: videoUrl,
    restSeconds: restSeconds,
  );
}

/// Turns the domain model into the rows to store.
extension TrainingPlanToRows on TrainingPlan {
  TrainingPlansCompanion toRow({required DateTime updatedAt}) =>
      TrainingPlansCompanion.insert(
        id: id.letter,
        focus: focus,
        updatedAt: Value(updatedAt),
      );

  /// One row per exercise, with its place in the plan.
  List<PlanExercisesCompanion> toExerciseRows({required DateTime updatedAt}) =>
      [
        for (final (position, exercise) in exercises.indexed)
          PlanExercisesCompanion.insert(
            id: exercise.id,
            planId: id.letter,
            position: position,
            name: exercise.name,
            sets: exercise.sets,
            reps: exercise.reps,
            howTo: exercise.howTo,
            videoUrl: Value(exercise.videoUrl),
            restSeconds: exercise.restSeconds,
            updatedAt: Value(updatedAt),
          ),
      ];
}
