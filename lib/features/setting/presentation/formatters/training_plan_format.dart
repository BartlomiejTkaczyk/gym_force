import 'package:gym_force/features/setting/domain/entities/training_plan.dart';
import 'package:gym_force/shared/l10n/l10n.dart';

/// The plan's focus and number of exercises on the Profile screen.
String formatTrainingPlan(TrainingPlan plan, AppLocalizations l10n) {
  final count = plan.exercises.length;
  final exercises = count == 0
      ? l10n.settingPlanNoExercises
      : l10n.settingPlanExerciseCount(count);
  final focus = plan.focus.trim();
  return focus.isEmpty ? exercises : '$focus · $exercises';
}

/// The sets and repetitions, e.g. "3 sets × 8–10".
String formatSetsAndReps(PlanExercise exercise, AppLocalizations l10n) {
  final reps = exercise.reps.trim();
  return l10n.settingPlanSetTarget(exercise.sets, reps.isEmpty ? '?' : reps);
}

/// The rest between sets, e.g. "1:30" or "0:45".
String formatRest(int seconds) =>
    '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';
