import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/kpi/domain/entities/circumference_measurement.dart';
import 'package:health_force_mockup/features/kpi/domain/entities/weight_measurement.dart';
import 'package:health_force_mockup/features/kpi/domain/enums/body_part.dart';

/// The weigh-ins and the circumferences measured.
abstract interface class BodyMeasurementRepository {
  /// Every weigh-in, oldest first, now and after every change.
  Stream<List<WeightMeasurement>> watchWeights();

  /// Every circumference measured, oldest first, now and after every change.
  Stream<List<CircumferenceMeasurement>> watchCircumferences();

  /// Stores [grams] as the weight on [date], in place of that day's weigh-in
  /// if there is one.
  Future<Result<void>> saveWeight(DateTime date, int grams);

  /// Stores each of [lengthsMm] as the circumference of its part on [date],
  /// in place of that day's measurement of the part if there is one.
  Future<Result<void>> saveCircumferences(
    DateTime date,
    Map<BodyPart, int> lengthsMm,
  );
}
