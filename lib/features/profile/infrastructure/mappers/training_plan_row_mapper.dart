import 'package:drift/drift.dart';
import 'package:health_force_mockup/features/profile/domain/entities/training_plan.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';

/// Turns a stored plan into the domain model.
extension TrainingPlanRowMapper on TrainingPlanRow {
  /// The plan with its [exercises], already in their order.
  TrainingPlan toDomain(TrainingPlanId id, List<PlanExercise> exercises) =>
      TrainingPlan(id: id, focus: focus, exercises: exercises);
}

extension PlanExerciseRowMapper on PlanExerciseRow {
  /// The exercise with its [photos], already in their order.
  PlanExercise toDomain([List<ExercisePhoto> photos = const []]) =>
      PlanExercise(
        id: id,
        name: name,
        sets: sets,
        reps: reps,
        howTo: howTo,
        videoUrl: videoUrl,
        restSeconds: restSeconds,
        photos: photos,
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

extension ExercisePhotoToRows on ExercisePhoto {
  /// The row of a photo just added, with its [image].
  ExercisePhotosCompanion toNewRow({
    required String exerciseId,
    required int position,
    required Uint8List image,
    required DateTime updatedAt,
  }) => ExercisePhotosCompanion.insert(
    id: id,
    exerciseId: exerciseId,
    position: position,
    caption: caption,
    image: image,
    updatedAt: Value(updatedAt),
  );

  /// The changes to a stored photo; its picture stays.
  ExercisePhotosCompanion toChangedRow({
    required int position,
    required DateTime updatedAt,
  }) => ExercisePhotosCompanion(
    position: Value(position),
    caption: Value(caption),
    updatedAt: Value(updatedAt),
  );
}
