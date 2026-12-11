import 'package:freezed_annotation/freezed_annotation.dart';

part 'measurement_plan.freezed.dart';

/// What the KPI settings say about when to measure: the start of the plan,
/// the days to weigh on and how often the rest is taken.
@freezed
abstract class MeasurementPlan with _$MeasurementPlan {
  const factory MeasurementPlan({
    /// The day of the first measurements; null until the user sets it.
    required DateTime? planStartDate,

    /// The days of the week to weigh on, by [DateTime.weekday].
    required Set<int> weighDays,
    required int waistEveryDays,
    required int circumferenceEveryDays,
    required int photosEveryDays,

    /// Whether the earlier body photos show without being asked for.
    required bool showPreviousPhotos,
  }) = _MeasurementPlan;

  /// The plan until the KPI settings are first changed.
  static const initial = MeasurementPlan(
    planStartDate: null,
    weighDays: {
      DateTime.monday,
      DateTime.wednesday,
      DateTime.friday,
      DateTime.sunday,
    },
    waistEveryDays: 14,
    circumferenceEveryDays: 28,
    photosEveryDays: 14,
    showPreviousPhotos: false,
  );
}
