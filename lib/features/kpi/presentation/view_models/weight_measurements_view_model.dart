import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/kpi/di/body_measurement_repository_provider.dart';
import 'package:health_force_mockup/features/kpi/domain/entities/weight_measurement.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'weight_measurements_view_model.g.dart';

/// Every weigh-in, oldest first, and the way to add one.
@riverpod
class WeightMeasurementsViewModel extends _$WeightMeasurementsViewModel {
  @override
  Stream<List<WeightMeasurement>> build() =>
      ref.watch(bodyMeasurementRepositoryProvider).watchWeights();

  /// Stores [grams] as the weight on [date]; a day weighed before keeps the
  /// new weight.
  Future<Result<void>> save(DateTime date, int grams) =>
      ref.read(bodyMeasurementRepositoryProvider).saveWeight(date, grams);
}
