import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_force_mockup/core/values/stepped_range.dart';

part 'training_plan.freezed.dart';

/// The two training plans the user alternates.
enum TrainingPlanId {
  a('A'),
  b('B');

  const TrainingPlanId(this.letter);

  /// How the plan is named and stored: 'A' or 'B'.
  final String letter;

  /// "Trening A" or "Trening B".
  String get planName => 'Trening $letter';

  /// The plan with [letter], or null when there is none.
  static TrainingPlanId? fromLetter(String? letter) =>
      values.where((id) => id.letter == letter).firstOrNull;
}

/// One exercise of a plan and how it is done.
@freezed
abstract class PlanExercise with _$PlanExercise {
  const factory PlanExercise({
    /// A UUID.
    required String id,
    required String name,
    required int sets,

    /// The repetitions of a set as typed, e.g. "10" or "8–10".
    required String reps,

    /// How to do the exercise, one step per line; empty when not described.
    required String howTo,
    String? videoUrl,

    /// The rest between sets.
    required int restSeconds,
  }) = _PlanExercise;

  const PlanExercise._();

  /// An exercise just added to a plan, before the user names it.
  factory PlanExercise.added(String id) => PlanExercise(
    id: id,
    name: 'Nowe ćwiczenie',
    sets: 3,
    reps: '10',
    howTo: '',
    restSeconds: 90,
  );

  static const setsRange = SteppedRange(min: 1, max: 10);

  /// From 15 seconds to 5 minutes, in steps of 15 seconds.
  static const restRange = SteppedRange(min: 15, max: 300, step: 15);

  /// The steps of [howTo] that have any text.
  List<String> get steps => [
    for (final line in howTo.split('\n'))
      if (line.trim().isNotEmpty) line.trim(),
  ];

  PlanExercise withName(String name) => copyWith(name: name);

  PlanExercise withSets(int sets) => copyWith(sets: setsRange.clamp(sets));

  PlanExercise withReps(String reps) => copyWith(reps: reps);

  PlanExercise withHowTo(String howTo) => copyWith(howTo: howTo);

  /// A link of only spaces counts as no link.
  PlanExercise withVideoUrl(String url) =>
      copyWith(videoUrl: url.trim().isEmpty ? null : url.trim());

  PlanExercise withRest(int seconds) =>
      copyWith(restSeconds: restRange.clamp(seconds));
}

/// A training plan: the muscle groups it works and its exercises.
@freezed
abstract class TrainingPlan with _$TrainingPlan {
  const factory TrainingPlan({
    required TrainingPlanId id,

    /// The muscle groups, e.g. "Nogi, plecy, klatka"; empty when not set.
    required String focus,

    /// In the order they come in the training.
    required List<PlanExercise> exercises,
  }) = _TrainingPlan;

  const TrainingPlan._();

  /// A plan nothing was set in yet.
  factory TrainingPlan.empty(TrainingPlanId id) =>
      TrainingPlan(id: id, focus: '', exercises: const []);

  /// "Trening A" or "Trening B".
  String get name => id.planName;

  TrainingPlan withFocus(String focus) => copyWith(focus: focus);

  /// The plan with [exercise] added at the end.
  TrainingPlan withExerciseAdded(PlanExercise exercise) =>
      copyWith(exercises: [...exercises, exercise]);

  /// The plan with the exercise [id] changed by [change].
  TrainingPlan withExerciseChanged(
    String id,
    PlanExercise Function(PlanExercise exercise) change,
  ) => copyWith(
    exercises: [
      for (final exercise in exercises)
        exercise.id == id ? change(exercise) : exercise,
    ],
  );

  /// The plan with the exercise [id] moved [by] places, -1 up and 1 down.
  /// An exercise is never moved past either end.
  TrainingPlan withExerciseMoved(String id, int by) {
    final from = exercises.indexWhere((exercise) => exercise.id == id);
    if (from == -1) return this;
    final to = (from + by).clamp(0, exercises.length - 1);
    final moved = [...exercises];
    moved.insert(to, moved.removeAt(from));
    return copyWith(exercises: moved);
  }

  TrainingPlan withExerciseRemoved(String id) => copyWith(
    exercises: [
      for (final exercise in exercises)
        if (exercise.id != id) exercise,
    ],
  );
}
