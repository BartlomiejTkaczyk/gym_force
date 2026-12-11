import 'package:freezed_annotation/freezed_annotation.dart';

part 'weight_measurement.freezed.dart';

/// A weigh-in: the weight on a day.
@freezed
abstract class WeightMeasurement with _$WeightMeasurement {
  const factory WeightMeasurement({
    required DateTime date,
    required int grams,
  }) = _WeightMeasurement;

  const WeightMeasurement._();

  /// The weights a weigh-in can have: 30 to 250.9 kg.
  static const minGrams = 30000;
  static const maxGrams = 250900;

  double get kg => grams / 1000;
}
