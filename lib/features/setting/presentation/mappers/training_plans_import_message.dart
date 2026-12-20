import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/features/setting/domain/errors/training_plans_file_error.dart';
import 'package:gym_force/shared/l10n/l10n.dart';

/// What to tell the user when importing training plans failed with [error].
String trainingPlansImportMessage(AppError error, AppLocalizations l10n) {
  if (error is! TrainingPlansFileError) return l10n.settingImportFailed;

  final location = switch ((error.plan, error.exercise)) {
    (final String plan, final int exercise) =>
      l10n.settingImportExerciseLocation(
        l10n.commonTrainingPlanName(plan),
        exercise,
      ),
    (final String plan, null) => l10n.commonTrainingPlanName(plan),
    _ => l10n.settingImportFileLocation,
  };

  return switch (error.problem) {
    TrainingPlansFileProblem.notArchive => l10n.settingImportNotArchive,
    TrainingPlansFileProblem.noPlans => l10n.settingImportNoPlans,
    TrainingPlansFileProblem.unknownFormat => l10n.settingImportUnknownFormat,
    TrainingPlansFileProblem.invalidData => l10n.settingImportInvalidData(
      location,
      error.field ?? '',
    ),
    TrainingPlansFileProblem.missingPhoto => l10n.settingImportMissingPhoto(
      location,
      error.file ?? '',
    ),
    TrainingPlansFileProblem.invalidPhoto => l10n.settingImportInvalidPhoto(
      location,
      error.file ?? '',
    ),
  };
}
