import 'package:health_force_mockup/features/setting/domain/ports/training_plans_reader.dart';
import 'package:health_force_mockup/features/setting/infrastructure/adapters/zip_training_plans_reader.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'training_plans_reader_provider.g.dart';

/// Reads training plans from a file the user picked.
@riverpod
TrainingPlansReader trainingPlansReader(Ref ref) =>
    const ZipTrainingPlansReader();
