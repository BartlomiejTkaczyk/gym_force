import 'package:drift/drift.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/setting/domain/entities/training_plan.dart';
import 'package:health_force_mockup/features/setting/domain/repositories/training_plan_repository.dart';
import 'package:health_force_mockup/features/setting/infrastructure/mappers/training_plan_row_mapper.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';
import 'package:health_force_mockup/shared/database/drift_errors.dart';
import 'package:health_force_mockup/shared/logging/app_log.dart';
import 'package:health_force_mockup/shared/logging/image_fingerprint.dart';

/// Keeps the training plans in the local database.
class DriftTrainingPlanRepository implements TrainingPlanRepository {
  const DriftTrainingPlanRepository(this._database);

  final AppDatabase _database;

  @override
  Stream<TrainingPlan> watch(TrainingPlanId id) {
    final plans = _database.trainingPlans;
    final exercises = _database.planExercises;
    final photos = _database.exercisePhotos;
    final query =
        _database.select(plans).join([
            leftOuterJoin(exercises, exercises.planId.equalsExp(plans.id)),
            // Without the pictures: the plan is read again after every
            // change, a picture only when it is shown.
            leftOuterJoin(
              photos,
              photos.exerciseId.equalsExp(exercises.id),
              useColumns: false,
            ),
          ])
          ..addColumns([photos.id, photos.caption])
          ..where(plans.id.equals(id.letter))
          ..orderBy([
            OrderingTerm.asc(exercises.position),
            OrderingTerm.asc(photos.position),
          ]);

    return query.watch().map((rows) {
      if (rows.isEmpty) return TrainingPlan.empty(id);

      // One row per photo, so an exercise with photos comes in several rows.
      final exerciseRows = <String, PlanExerciseRow>{};
      final photosByExercise = <String, List<ExercisePhoto>>{};
      for (final row in rows) {
        final exercise = row.readTableOrNull(exercises);
        if (exercise == null) continue;
        exerciseRows[exercise.id] = exercise;
        final exercisePhotos = photosByExercise.putIfAbsent(
          exercise.id,
          () => [],
        );
        final photoId = row.read(photos.id);
        if (photoId == null) continue;
        exercisePhotos.add(
          ExercisePhoto(id: photoId, caption: row.read(photos.caption) ?? ''),
        );
      }

      return rows.first.readTable(plans).toDomain(id, [
        for (final exercise in exerciseRows.values)
          exercise.toDomain(photosByExercise[exercise.id] ?? const []),
      ]);
    }).mapDriftErrors();
  }

  @override
  Future<Result<void>> save(
    TrainingPlan plan, {
    Map<String, Uint8List> newImages = const {},
  }) => saveAll([plan], newImages: newImages);

  @override
  Future<Result<void>> saveAll(
    List<TrainingPlan> plans, {
    Map<String, Uint8List> newImages = const {},
  }) => runDrift(() async {
    final stored = <String, Uint8List>{};

    await _database.transaction(() async {
      final now = DateTime.now();
      for (final plan in plans) {
        await _write(plan, newImages: newImages, stored: stored, now: now);
      }
    });

    // The id and a fingerprint only: the picture stays out of the log.
    for (final MapEntry(key: id, value: image) in stored.entries) {
      appLog.info('Exercise photo stored: $id, ${imageFingerprint(image)}');
    }
  });

  /// Writes [plan] inside a transaction; the pictures written go to
  /// [stored].
  Future<void> _write(
    TrainingPlan plan, {
    required Map<String, Uint8List> newImages,
    required Map<String, Uint8List> stored,
    required DateTime now,
  }) async {
    final exercises = _database.planExercises;
    final photos = _database.exercisePhotos;
    final exerciseIds = [for (final exercise in plan.exercises) exercise.id];
    final photoIds = [
      for (final exercise in plan.exercises)
        for (final photo in exercise.photos) photo.id,
    ];

    await _database
        .into(_database.trainingPlans)
        .insertOnConflictUpdate(plan.toRow(updatedAt: now));
    // Updated in place, not replaced, so what belongs to an exercise stays.
    // The photos of a removed exercise go with it.
    await (_database.delete(exercises)..where(
          (exercise) =>
              exercise.planId.equals(plan.id.letter) &
              exercise.id.isNotIn(exerciseIds),
        ))
        .go();
    await (_database.delete(photos)..where(
          (photo) =>
              photo.exerciseId.isIn(exerciseIds) & photo.id.isNotIn(photoIds),
        ))
        .go();

    await _database.batch((batch) {
      batch.insertAllOnConflictUpdate(
        exercises,
        plan.toExerciseRows(updatedAt: now),
      );
      for (final exercise in plan.exercises) {
        for (final (position, photo) in exercise.photos.indexed) {
          final image = newImages[photo.id];
          if (image != null) {
            stored[photo.id] = image;
            batch.insert(
              photos,
              photo.toNewRow(
                exerciseId: exercise.id,
                position: position,
                image: image,
                updatedAt: now,
              ),
              mode: InsertMode.insertOrReplace,
            );
          } else {
            // A photo whose picture was never stored is left out.
            batch.update(
              photos,
              photo.toChangedRow(position: position, updatedAt: now),
              where: (row) => row.id.equals(photo.id),
            );
          }
        }
      }
    });
  }

  @override
  Future<Result<Uint8List?>> readPhotoImage(String photoId) => runDrift(() {
    final photos = _database.exercisePhotos;
    final query = _database.selectOnly(photos)
      ..addColumns([photos.image])
      ..where(photos.id.equals(photoId));
    return query.map((row) => row.read(photos.image)).getSingleOrNull();
  });
}
