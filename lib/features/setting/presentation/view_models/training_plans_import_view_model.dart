import 'dart:typed_data';

import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/setting/di/training_plan_repository_provider.dart';
import 'package:health_force_mockup/features/setting/di/training_plans_reader_provider.dart';
import 'package:health_force_mockup/features/setting/domain/entities/training_plans_import.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'training_plans_import_view_model.g.dart';

/// Importing training plans from a file: first [read], then, once the user
/// agrees, [store]. The state says whether either is running.
@riverpod
class TrainingPlansImportViewModel extends _$TrainingPlansImportViewModel {
  @override
  bool build() => false;

  /// The plans in the file [bytes]; nothing is stored yet.
  Future<Result<TrainingPlansImport>> read(Uint8List bytes) =>
      _busy(() => ref.read(trainingPlansReaderProvider).read(bytes));

  /// Replaces the stored plans with the same letters by [plans], all of them
  /// or none.
  Future<Result<void>> store(TrainingPlansImport plans) => _busy(
    () => ref
        .read(trainingPlanRepositoryProvider)
        .saveAll(plans.plans, newImages: plans.images),
  );

  Future<T> _busy<T>(Future<T> Function() work) async {
    state = true;
    try {
      return await work();
    } finally {
      if (ref.mounted) state = false;
    }
  }
}
