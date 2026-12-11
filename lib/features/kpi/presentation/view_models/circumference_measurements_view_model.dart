import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/kpi/di/body_measurement_repository_provider.dart';
import 'package:health_force_mockup/features/kpi/domain/entities/circumference_measurement.dart';
import 'package:health_force_mockup/features/kpi/domain/enums/body_part.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'circumference_measurements_view_model.g.dart';

/// Every circumference measured, oldest first, and the way to add some.
@riverpod
class CircumferenceMeasurementsViewModel
    extends _$CircumferenceMeasurementsViewModel {
  @override
  Stream<List<CircumferenceMeasurement>> build() =>
      ref.watch(bodyMeasurementRepositoryProvider).watchCircumferences();

  /// Stores each of [lengthsMm] as the circumference of its part on [date];
  /// a part measured before that day keeps the new length.
  Future<Result<void>> save(DateTime date, Map<BodyPart, int> lengthsMm) => ref
      .read(bodyMeasurementRepositoryProvider)
      .saveCircumferences(date, lengthsMm);
}
