import 'dart:typed_data';

import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/setting/domain/entities/training_plans_import.dart';
import 'package:health_force_mockup/features/setting/domain/errors/training_plans_file_error.dart';

/// Reads training plans from a file the user picked.
abstract interface class TrainingPlansReader {
  /// The plans in [bytes], each exercise and photo with a new id. Gives a
  /// [TrainingPlansFileError] when the file is not one of training plans.
  Future<Result<TrainingPlansImport>> read(Uint8List bytes);
}
