import 'package:gym_force/features/setting/domain/entities/kpi_settings.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:intl/intl.dart';

/// Grams as kilograms without the unit, e.g. 500 → "0,5" in Polish.
String formatKg(int grams, String locale) =>
    NumberFormat('0.#', locale).format(grams / 1000);

/// Millimetres as centimetres without the unit, e.g. 5 → "0,5" in Polish.
String formatCm(int mm, String locale) =>
    NumberFormat('0.#', locale).format(mm / 10);

/// The weight and circumference goals on the Profile screen.
String formatKpiSettings(KpiSettings settings, AppLocalizations l10n) {
  final locale = l10n.localeName;
  return l10n.settingKpiSummary(
    formatKg(settings.slightLossGrams, locale),
    formatKg(settings.steadyWeightGrams, locale),
    l10n.settingKpiWeeks(settings.weightPeriodWeeks),
    formatCm(settings.waistLossMinMm, locale),
    formatCm(settings.waistLossMaxMm, locale),
    l10n.settingKpiWeeks(settings.waistPeriodWeeks),
  );
}
