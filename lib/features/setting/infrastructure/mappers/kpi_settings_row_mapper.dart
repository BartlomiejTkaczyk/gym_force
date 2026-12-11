import 'package:drift/drift.dart';
import 'package:health_force_mockup/features/setting/domain/entities/kpi_settings.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';

/// Turns stored KPI settings into the domain model.
extension KpiSettingsRowMapper on KpiSettingsRow {
  KpiSettings toDomain() => KpiSettings(
    planStartDate: planStartDate,
    steadyWeightGrams: steadyWeightGrams,
    slightLossGrams: slightLossGrams,
    weightPeriodWeeks: weightPeriodWeeks,
    weighDays: {
      for (var weekday = DateTime.monday; weekday <= DateTime.sunday; weekday++)
        if (weighDays & _bitOf(weekday) != 0) weekday,
    },
    waistPeriodWeeks: waistPeriodWeeks,
    waistLossMinMm: waistLossMinMm,
    waistLossMaxMm: waistLossMaxMm,
    waistEveryDays: waistEveryDays,
    circumferenceGainMinMm: circumferenceGainMinMm,
    circumferenceGainMaxMm: circumferenceGainMaxMm,
    circumferencePeriodWeeks: circumferencePeriodWeeks,
    circumferenceEveryDays: circumferenceEveryDays,
    showPreviousPhotos: showPreviousPhotos,
    photosEveryDays: photosEveryDays,
  );
}

/// Turns the domain model into the row to store.
extension KpiSettingsToRow on KpiSettings {
  KpiSettingsCompanion toRow({required DateTime updatedAt}) =>
      KpiSettingsCompanion.insert(
        id: const Value(1),
        planStartDate: Value(planStartDate),
        steadyWeightGrams: steadyWeightGrams,
        slightLossGrams: slightLossGrams,
        weightPeriodWeeks: weightPeriodWeeks,
        weighDays: weighDays.fold(0, (mask, weekday) => mask | _bitOf(weekday)),
        waistPeriodWeeks: waistPeriodWeeks,
        waistLossMinMm: waistLossMinMm,
        waistLossMaxMm: waistLossMaxMm,
        waistEveryDays: waistEveryDays,
        circumferenceGainMinMm: circumferenceGainMinMm,
        circumferenceGainMaxMm: circumferenceGainMaxMm,
        circumferencePeriodWeeks: circumferencePeriodWeeks,
        circumferenceEveryDays: circumferenceEveryDays,
        showPreviousPhotos: showPreviousPhotos,
        photosEveryDays: photosEveryDays,
        updatedAt: Value(updatedAt),
      );
}

/// The bit of [weekday] in the stored set of days: Monday is bit 0.
int _bitOf(int weekday) => 1 << (weekday - 1);
