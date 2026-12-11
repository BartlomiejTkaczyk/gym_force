import 'package:health_force_mockup/core/errors/app_error.dart';

/// What is wrong with a file of training plans.
enum TrainingPlansFileProblem {
  /// The file is not a ZIP archive.
  notArchive,

  /// The archive has no `plans.json`.
  noPlans,

  /// `plans.json` is not in the plans format, or in a version this app
  /// cannot read.
  unknownFormat,

  /// A plan or an exercise lacks a field or has a wrong value.
  invalidData,

  /// A photo named in `plans.json` is not in the archive.
  missingPhoto,

  /// A photo is not a JPEG, PNG or WebP picture, or is too large.
  invalidPhoto,
}

/// A file of training plans that cannot be imported.
///
/// Says where the problem is as written in the file: the letter of the
/// [plan], the place of the [exercise] in it from 1, the [field] and the
/// photo [file].
final class TrainingPlansFileError extends AppError {
  const TrainingPlansFileError(
    this.problem, {
    this.plan,
    this.exercise,
    this.field,
    this.file,
    super.cause,
    super.stackTrace,
  });

  final TrainingPlansFileProblem problem;
  final String? plan;
  final int? exercise;
  final String? field;
  final String? file;
}
