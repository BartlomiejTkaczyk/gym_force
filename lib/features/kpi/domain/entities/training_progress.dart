import 'package:health_force_mockup/features/kpi/domain/entities/training_history.dart';

/// How a training went against the one before it of the same plan.
enum TrainingProgressKind {
  /// Better in enough exercises.
  progress,

  /// Better in too few.
  noProgress,

  /// The first training of its plan: nothing to set it against.
  first,

  /// The training was missed.
  skipped,
}

/// A training on the strip of the trainings, with how it went.
class TrainingProgress {
  const TrainingProgress({
    required this.training,
    required this.kind,
    this.better = 0,
    this.compared = 0,
  });

  /// The share of the exercises that must be better for a training to count
  /// as progress, in percent.
  static const progressPercent = 80;

  final LoggedTraining training;
  final TrainingProgressKind kind;

  /// The exercises that went better than last time.
  final int better;

  /// The exercises done both times.
  final int compared;
}

/// Each of [trainings] (oldest first) with how it went.
///
/// Each exercise of a training with results is set against its last time:
/// it is better with a heavier top weight, or the same weight and more
/// repetitions. A missed training is skipped; a training without a saved
/// set is left out.
List<TrainingProgress> trainingProgressOf(List<LoggedTraining> trainings) {
  final lastTime = <String, LoggedExercise>{};
  final list = <TrainingProgress>[];

  for (final training in trainings) {
    if (training.isMissed) {
      list.add(
        TrainingProgress(
          training: training,
          kind: TrainingProgressKind.skipped,
        ),
      );
      continue;
    }
    if (training.exercises.isEmpty) continue;

    var better = 0;
    var compared = 0;
    for (final exercise in training.exercises) {
      final before = lastTime[exercise.id];
      lastTime[exercise.id] = exercise;
      if (before == null) continue;
      compared++;
      if (exercise.isBetterThan(before)) better++;
    }

    list.add(
      TrainingProgress(
        training: training,
        kind: compared == 0
            ? TrainingProgressKind.first
            : better * 100 >= TrainingProgress.progressPercent * compared
            ? TrainingProgressKind.progress
            : TrainingProgressKind.noProgress,
        better: better,
        compared: compared,
      ),
    );
  }
  return list;
}
