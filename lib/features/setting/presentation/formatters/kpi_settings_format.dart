import 'package:health_force_mockup/features/setting/domain/entities/kpi_settings.dart';
import 'package:health_force_mockup/shared/ui/formatters/plural.dart';
import 'package:intl/intl.dart';

final _decimal = NumberFormat('0.#', 'pl');

/// Grams as kilograms without the unit, e.g. 500 → "0,5".
String formatKg(int grams) => _decimal.format(grams / 1000);

/// Millimetres as centimetres without the unit, e.g. 5 → "0,5".
String formatCm(int mm) => _decimal.format(mm / 10);

/// Weeks as shown in the KPI settings, e.g. "4 tyg.".
String formatWeeks(int weeks) => '$weeks tyg.';

/// Days as shown in the KPI settings, e.g. "1 dzień", "14 dni".
String formatDays(int days) => '$days ${plural(days, 'dzień', 'dni', 'dni')}';

/// The KPI settings in one line, e.g. "Waga od −1 do +0,5 kg / 4 tyg. ·
/// talia −0,5–2 cm / 4 tyg. · obwody bez spadku".
String formatKpiSettings(KpiSettings settings) =>
    'Waga od −${formatKg(settings.slightLossGrams)} do '
    '+${formatKg(settings.steadyWeightGrams)} kg / '
    '${formatWeeks(settings.weightPeriodWeeks)} · '
    'talia −${formatCm(settings.waistLossMinMm)}–'
    '${formatCm(settings.waistLossMaxMm)} cm / '
    '${formatWeeks(settings.waistPeriodWeeks)} · obwody bez spadku';
