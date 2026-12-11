import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_force_mockup/features/kpi/domain/enums/body_part.dart';

part 'circumference_measurement.freezed.dart';

/// The circumference of a body part on a day.
@freezed
abstract class CircumferenceMeasurement with _$CircumferenceMeasurement {
  const factory CircumferenceMeasurement({
    required DateTime date,
    required BodyPart part,
    required int mm,
  }) = _CircumferenceMeasurement;

  const CircumferenceMeasurement._();

  double get cm => mm / 10;
}
