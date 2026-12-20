import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/features/kpi/domain/entities/training_history.dart';
import 'package:gym_force/features/kpi/domain/entities/training_progress.dart';

/// A training of plan A on [day] of December 2026 with one exercise, its
/// heaviest set [kg] for 10.
LoggedTraining _trainingA(int day, double kg, {bool isExtra = false}) =>
    LoggedTraining(
      date: DateTime(2026, 12, day),
      planId: 'A',
      isMissed: false,
      isExtra: isExtra,
      exercises: [
        LoggedExercise(
          id: 'squat',
          name: 'Przysiad',
          planId: 'A',
          position: 0,
          sets: [LoggedSet(weightGrams: (kg * 1000).round(), reps: 10)],
        ),
      ],
    );

void main() {
  test('an extra training is set against the last one of its plan, and the '
      'next against it', () {
    final progress = trainingProgressOf([
      _trainingA(14, 60),
      _trainingA(17, 62.5, isExtra: true),
      _trainingA(19, 62.5),
    ]);

    expect(
      [for (final entry in progress) entry.kind],
      [
        TrainingProgressKind.first,
        TrainingProgressKind.progress,
        TrainingProgressKind.noProgress,
      ],
    );
    expect(progress[1].training.isExtra, isTrue);
  });
}
