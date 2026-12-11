import 'package:health_force_mockup/core/errors/app_error.dart';
import 'package:health_force_mockup/features/setting/domain/errors/training_plans_file_error.dart';

/// What to tell the user when importing training plans failed with [error].
String trainingPlansImportMessage(AppError error) {
  if (error is! TrainingPlansFileError) {
    return 'Nie udało się zaimportować planów.';
  }

  final plan = error.plan;
  final exercise = error.exercise;
  final where = switch ((plan, exercise)) {
    (final String plan, final int exercise) =>
      'Trening $plan, ćwiczenie $exercise',
    (final String plan, null) => 'Trening $plan',
    _ => 'Plik plans.json',
  };

  return switch (error.problem) {
    TrainingPlansFileProblem.notArchive => 'Ten plik nie jest archiwum ZIP.',
    TrainingPlansFileProblem.noPlans =>
      'W archiwum nie ma pliku plans.json z planami.',
    TrainingPlansFileProblem.unknownFormat =>
      'Plik plans.json nie zawiera planów treningowych w formacie, który ta '
          'wersja aplikacji zna.',
    TrainingPlansFileProblem.invalidData =>
      '$where: brak albo błędna wartość „${error.field}”.',
    TrainingPlansFileProblem.missingPhoto =>
      '$where: w archiwum nie ma zdjęcia „${error.file}”.',
    TrainingPlansFileProblem.invalidPhoto =>
      '$where: „${error.file}” nie jest zdjęciem JPEG, PNG ani WebP '
          'albo ma ponad 5 MB.',
  };
}
