/// A set saved in a training.
class LoggedSet {
  const LoggedSet({required this.weightGrams, required this.reps});

  /// 80 kg is 80000.
  final int weightGrams;
  final int reps;

  double get kg => weightGrams / 1000;
}

/// An exercise of a training with the sets saved for it, in their order.
class LoggedExercise {
  const LoggedExercise({
    required this.id,
    required this.name,
    required this.planId,
    required this.position,
    required this.sets,
  });

  final String id;
  final String name;

  /// 'A' or 'B'.
  final String planId;

  /// The place in its plan, from 0.
  final int position;

  /// Never empty.
  final List<LoggedSet> sets;

  /// The heaviest weight of the training.
  int get topWeightGrams =>
      sets.map((set) => set.weightGrams).reduce((a, b) => a > b ? a : b);

  /// The most repetitions done with the heaviest weight in one set.
  int get topReps => sets
      .where((set) => set.weightGrams == topWeightGrams)
      .map((set) => set.reps)
      .reduce((a, b) => a > b ? a : b);

  /// The repetitions done with the heaviest weight in all sets together.
  int get repsAtTopWeight => sets
      .where((set) => set.weightGrams == topWeightGrams)
      .fold(0, (sum, set) => sum + set.reps);

  /// Whether this is a step up from [before]: a heavier top weight, or the
  /// same one with more repetitions.
  bool isBetterThan(LoggedExercise before) =>
      topWeightGrams > before.topWeightGrams ||
      (topWeightGrams == before.topWeightGrams &&
          repsAtTopWeight > before.repsAtTopWeight);
}

/// A training that is done or missed, with what was saved in it.
class LoggedTraining {
  const LoggedTraining({
    required this.date,
    required this.planId,
    required this.isMissed,
    required this.exercises,
    this.isExtra = false,
  });

  final DateTime date;

  /// 'A' or 'B'; null when no plan was chosen for it.
  final String? planId;
  final bool isMissed;

  /// The exercises with a saved set, in the order of the plan.
  final List<LoggedExercise> exercises;

  /// Whether it was an extra training: one done on a day without a
  /// training in the plan. It counts as any other.
  final bool isExtra;
}

/// The trainings behind the user, oldest first, with the muscle groups of
/// each plan.
class TrainingHistory {
  const TrainingHistory({required this.trainings, required this.planFocus});

  static const empty = TrainingHistory(trainings: [], planFocus: {});

  final List<LoggedTraining> trainings;

  /// The muscle groups of the plans, by plan id; a plan without any is left
  /// out.
  final Map<String, String> planFocus;

  /// The trainings done with a saved set. A missed one counts for nothing,
  /// even with sets saved before it was set to missed, as on the strip of
  /// the trainings.
  Iterable<LoggedTraining> get withResults => trainings.where(
    (training) => !training.isMissed && training.exercises.isNotEmpty,
  );
}
