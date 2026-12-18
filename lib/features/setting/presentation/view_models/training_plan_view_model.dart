import 'dart:typed_data';

import 'package:gym_force/core/changes/change_queue.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/setting/di/training_plan_repository_provider.dart';
import 'package:gym_force/features/setting/domain/entities/training_plan.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'training_plan_view_model.g.dart';

/// The training plan [id] and its changes. Each change is shown at once and
/// stored in turn; see [ChangeQueue].
@riverpod
class TrainingPlanViewModel extends _$TrainingPlanViewModel {
  late final _changes = ChangeQueue<TrainingPlan>(
    show: (plan) {
      if (ref.mounted) state = AsyncData(plan);
    },
  );

  @override
  Stream<TrainingPlan> build(TrainingPlanId id) =>
      ref.watch(trainingPlanRepositoryProvider).watch(id).map(_changes.read);

  Future<Result<void>> changeFocus(String focus) =>
      _change((plan) => plan.withFocus(focus));

  /// Adds a new exercise at the end of the plan. Gives back its id at once,
  /// so it can be opened while it is stored.
  ({String id, Future<Result<void>> saved}) addExercise({
    required String name,
  }) {
    final id = const Uuid().v4();
    return (
      id: id,
      saved: _change(
        (plan) => plan.withExerciseAdded(PlanExercise.added(id, name: name)),
      ),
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

  /// Adds the [images] at the end of the exercise's gallery, as many
  /// as fit in [PlanExercise.maxPhotos].
  Future<Result<void>> addPhotos(String exerciseId, List<Uint8List> images) {
    final added = {for (final image in images) const Uuid().v4(): image};
    return _change(
      (plan) => plan.withExerciseChanged(
        exerciseId,
        (exercise) => exercise.withPhotosAdded([
          for (final id in added.keys) ExercisePhoto(id: id, caption: ''),
        ]),
      ),
      newImages: added,
    );
  }

  /// Swaps the picture of the photo [photoId] for [image]. The
  /// caption and the place stay.
  Future<Result<void>> replacePhoto(
    String exerciseId,
    String photoId,
    Uint8List image,
  ) {
    // A new id, so a picture once read is never stale.
    final id = const Uuid().v4();
    return _change(
      (plan) => plan.withExerciseChanged(exerciseId, (exercise) {
        final old = exercise.photos.where((photo) => photo.id == photoId);
        if (old.isEmpty) return exercise;
        return exercise.withPhotoReplaced(photoId, old.first.copyWith(id: id));
      }),
      newImages: {id: image},
    );
  }

  /// A change with [newImages] is shown only once stored: a photo on screen
  /// always has its picture to read.
  Future<Result<void>> _change(
    TrainingPlan Function(TrainingPlan plan) change, {
    Map<String, Uint8List> newImages = const {},
  }) {
    final repository = ref.read(trainingPlanRepositoryProvider);
    return _changes.add(
      change,
      store: (plan) => repository.save(plan, newImages: newImages),
      showAtOnce: newImages.isEmpty,
    );
  }
}
