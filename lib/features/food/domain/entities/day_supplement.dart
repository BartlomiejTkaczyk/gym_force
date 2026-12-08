import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_force_mockup/shared/supplements/supplement_color.dart';
import 'package:health_force_mockup/shared/supplements/supplement_shape.dart';

part 'day_supplement.freezed.dart';

/// A supplement on one day: how it looks and whether it was taken that day.
@freezed
abstract class DaySupplement with _$DaySupplement {
  const factory DaySupplement({
    required String id,
    required String name,

    /// As the user wrote it, e.g. "5 g" or "1 kapsułka".
    required String dose,
    required SupplementShape shape,
    required SupplementColor color,

    /// The time of the daily reminder; null without one.
    int? reminderMinuteOfDay,
    required bool taken,
  }) = _DaySupplement;
}
