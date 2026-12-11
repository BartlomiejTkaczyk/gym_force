import 'dart:typed_data';

import 'package:health_force_mockup/features/setting/domain/entities/training_plan.dart';

/// Training plans read from a file, ready to replace the stored plans with
/// the same letters.
final class TrainingPlansImport {
  const TrainingPlansImport({required this.plans, required this.images});

  /// The plans in the file, one per letter, in the file's order.
  final List<TrainingPlan> plans;

  /// The picture of every photo of [plans], by [ExercisePhoto.id].
  final Map<String, Uint8List> images;

  int get exerciseCount =>
      plans.fold(0, (count, plan) => count + plan.exercises.length);

  int get photoCount => images.length;
}
