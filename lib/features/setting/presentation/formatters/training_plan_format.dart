import 'package:health_force_mockup/features/setting/domain/entities/training_plan.dart';
import 'package:health_force_mockup/shared/ui/formatters/plural.dart';

/// The plan in one line, e.g. "Nogi, plecy, klatka · 5 ćwiczeń".
String formatTrainingPlan(TrainingPlan plan) {
  final count = plan.exercises.length;
  final exercises = count == 0
      ? 'bez ćwiczeń'
      : '$count ${plural(count, 'ćwiczenie', 'ćwiczenia', 'ćwiczeń')}';
  final focus = plan.focus.trim();
  return focus.isEmpty ? exercises : '$focus · $exercises';
}

/// The sets and repetitions, e.g. "3 serie × 8–10".
String formatSetsAndReps(PlanExercise exercise) {
  final sets = exercise.sets;
  final reps = exercise.reps.trim();
  return '$sets ${plural(sets, 'seria', 'serie', 'serii')} × '
      '${reps.isEmpty ? '?' : reps}';
}

/// The rest between sets, e.g. "1:30" or "0:45".
String formatRest(int seconds) =>
    '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';
