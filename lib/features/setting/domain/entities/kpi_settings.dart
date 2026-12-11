import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_force_mockup/core/values/stepped_range.dart';

part 'kpi_settings.freezed.dart';

/// The KPI settings: the start of the plan, the limits of each measurement
/// and how often it is taken.
///
/// Weights are in grams and lengths in millimetres.
@freezed
abstract class KpiSettings with _$KpiSettings {
  const factory KpiSettings({
    /// The day of the first measurements; null until the user sets it.
    required DateTime? planStartDate,

    /// How far the weight may move and still count as steady.
    required int steadyWeightGrams,

    /// The loss up to which the weight counts as slightly lower.
    required int slightLossGrams,
    required int weightPeriodWeeks,

    /// The days of the week to weigh on, by [DateTime.weekday].
    required Set<int> weighDays,
    required int waistPeriodWeeks,
    required int waistLossMinMm,
    required int waistLossMaxMm,
    required int waistEveryDays,

    /// The least and the most the arm, the chest and the thigh should gain.
    required int circumferenceGainMinMm,
    required int circumferenceGainMaxMm,
    required int circumferencePeriodWeeks,
    required int circumferenceEveryDays,

    /// Whether the earlier body photos show without being asked for.
    required bool showPreviousPhotos,
    required int photosEveryDays,
  }) = _KpiSettings;

  const KpiSettings._();

  /// The settings until the user changes them.
  static const initial = KpiSettings(
    planStartDate: null,
    steadyWeightGrams: 500,
    slightLossGrams: 1000,
    weightPeriodWeeks: 4,
    weighDays: {
      DateTime.monday,
      DateTime.wednesday,
      DateTime.friday,
      DateTime.sunday,
    },
    waistPeriodWeeks: 4,
    waistLossMinMm: 5,
    waistLossMaxMm: 20,
    waistEveryDays: 14,
    circumferenceGainMinMm: 5,
    circumferenceGainMaxMm: 10,
    circumferencePeriodWeeks: 12,
    circumferenceEveryDays: 28,
    showPreviousPhotos: false,
    photosEveryDays: 14,
  );

  /// The weeks the weight and the waist can be compared over.
  static const periodRange = SteppedRange(min: 1, max: 12);

  /// The weeks the arm, the chest and the thigh can be compared over.
  static const circumferencePeriodRange = SteppedRange(min: 1, max: 24);

  /// The days there can be between two measurements or sets of photos.
  static const everyDaysRange = SteppedRange(min: 1, max: 56);

  /// The steady weight: from nothing up to the slight loss, in 0.1 kg.
  SteppedRange get steadyWeightRange =>
      SteppedRange(min: 0, max: slightLossGrams, step: 100);

  /// The slight loss: from the steady weight up to 5 kg, in 0.1 kg.
  SteppedRange get slightLossRange =>
      SteppedRange(min: steadyWeightGrams, max: 5000, step: 100);

  /// The least loss of the waist: from nothing up to the most.
  SteppedRange get waistLossMinRange =>
      SteppedRange(min: 0, max: waistLossMaxMm);

  /// The most loss of the waist: from the least up to 20 cm.
  SteppedRange get waistLossMaxRange =>
      SteppedRange(min: waistLossMinMm, max: 200);

  /// The least gain of a circumference: from nothing up to the most.
  SteppedRange get circumferenceGainMinRange =>
      SteppedRange(min: 0, max: circumferenceGainMaxMm);

  /// The most gain of a circumference: from the least up to 10 cm.
  SteppedRange get circumferenceGainMaxRange =>
      SteppedRange(min: circumferenceGainMinMm, max: 100);

  KpiSettings withPlanStart(DateTime date) =>
      copyWith(planStartDate: DateTime(date.year, date.month, date.day));

  KpiSettings withSteadyWeight(int grams) =>
      copyWith(steadyWeightGrams: steadyWeightRange.clamp(grams));

  KpiSettings withSlightLoss(int grams) =>
      copyWith(slightLossGrams: slightLossRange.clamp(grams));

  KpiSettings withWeightPeriod(int weeks) =>
      copyWith(weightPeriodWeeks: periodRange.clamp(weeks));

  /// The settings with [weekday] one of the days to weigh on when [on], or
  /// not one of them.
  KpiSettings withWeighDay(int weekday, {required bool on}) => copyWith(
    weighDays: on ? {...weighDays, weekday} : weighDays.difference({weekday}),
  );

  KpiSettings withWaistPeriod(int weeks) =>
      copyWith(waistPeriodWeeks: periodRange.clamp(weeks));

  KpiSettings withWaistLossMin(int mm) =>
      copyWith(waistLossMinMm: waistLossMinRange.clamp(mm));

  KpiSettings withWaistLossMax(int mm) =>
      copyWith(waistLossMaxMm: waistLossMaxRange.clamp(mm));

  KpiSettings withWaistEvery(int days) =>
      copyWith(waistEveryDays: everyDaysRange.clamp(days));

  KpiSettings withCircumferenceGainMin(int mm) =>
      copyWith(circumferenceGainMinMm: circumferenceGainMinRange.clamp(mm));

  KpiSettings withCircumferenceGainMax(int mm) =>
      copyWith(circumferenceGainMaxMm: circumferenceGainMaxRange.clamp(mm));

  KpiSettings withCircumferencePeriod(int weeks) =>
      copyWith(circumferencePeriodWeeks: circumferencePeriodRange.clamp(weeks));

  KpiSettings withCircumferenceEvery(int days) =>
      copyWith(circumferenceEveryDays: everyDaysRange.clamp(days));

  KpiSettings withPhotosEvery(int days) =>
      copyWith(photosEveryDays: everyDaysRange.clamp(days));
}
