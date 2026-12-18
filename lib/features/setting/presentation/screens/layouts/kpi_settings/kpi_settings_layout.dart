import 'package:gym_force/features/setting/domain/entities/kpi_settings.dart';
import 'package:gym_force/features/setting/presentation/formatters/kpi_settings_format.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/app_background.dart';
import 'package:gym_force/shared/ui/screen_header.dart';
import 'package:gym_force/shared/ui/settings/date_field.dart';
import 'package:gym_force/shared/ui/settings/decimal_field.dart';
import 'package:gym_force/shared/ui/settings/number_stepper.dart';
import 'package:gym_force/shared/ui/settings/settings_group.dart';
import 'package:gym_force/shared/ui/settings/settings_load_error.dart';
import 'package:gym_force/shared/ui/settings/settings_row.dart';
import 'package:gym_force/shared/ui/settings/settings_switch.dart';
import 'package:gym_force/shared/ui/settings/weekday_picker.dart';
import 'package:material_ui/material_ui.dart';

/// A change of the KPI settings: the settings as they are, turned into the
/// settings as they should be.
typedef KpiSettingsChange = KpiSettings Function(KpiSettings settings);

/// The composition of the KPI settings: the start of the plan, the limits
/// of the weight, the waist and the other circumferences, and the body
/// photos.
///
/// Shows only the header while [settings] are being read, and a way to try
/// again when they [failed]. [today] bounds the start of the plan.
class KpiSettingsLayout extends StatelessWidget {
  const KpiSettingsLayout({
    super.key,
    required this.settings,
    this.failed = false,
    required this.today,
    required this.onChanged,
    required this.onRetry,
    required this.onBack,
  });

  final KpiSettings? settings;
  final bool failed;
  final DateTime today;
  final ValueChanged<KpiSettingsChange> onChanged;
  final VoidCallback onRetry;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final settings = this.settings;

    return Stack(
      fit: StackFit.expand,
      children: [
        const AppBackground(),
        SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(top: 4, bottom: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ScreenHeader(title: context.l10n.kpiAreaName, onBack: onBack),
                if (settings != null)
                  ..._groups(settings, context.l10n)
                else if (failed)
                  SettingsLoadError(onRetry: onRetry),
              ],
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _groups(KpiSettings settings, AppLocalizations l10n) {
    final locale = l10n.localeName;
    final threshold = formatCm(5, locale);
    return [
      SettingsGroup(
        title: l10n.settingKpiPlan,
        note: l10n.settingKpiPlanNote,
        children: [
          SettingsRow(
            label: l10n.settingKpiPlanStart,
            hint: l10n.settingKpiPlanStartHint,
            child: DateField(
              label: l10n.settingKpiPlanStart,
              date: settings.planStartDate,
              firstDate: DateTime(today.year - 2, today.month, today.day),
              lastDate: DateTime(today.year + 1, today.month, today.day),
              onChanged: (date) => onChanged((s) => s.withPlanStart(date)),
            ),
          ),
        ],
      ),
      SettingsGroup(
        title: l10n.settingKpiWeight,
        note: l10n.settingKpiWeightNote(
          settings.weightPeriodWeeks,
          formatKg(settings.steadyWeightGrams, locale),
          formatKg(settings.slightLossGrams, locale),
        ),
        children: [
          SettingsRow(
            label: l10n.settingKpiSteadyWeight,
            hint: l10n.settingKpiSteadyWeightHint,
            child: DecimalField(
              label: l10n.settingKpiSteadyWeight,
              tenths: settings.steadyWeightGrams ~/ 100,
              min: settings.steadyWeightRange.min ~/ 100,
              max: settings.steadyWeightRange.max ~/ 100,
              unit: 'kg',
              onChanged: (tenths) =>
                  onChanged((s) => s.withSteadyWeight(tenths * 100)),
            ),
          ),
          SettingsRow(
            label: l10n.settingKpiSlightLoss,
            hint: l10n.settingKpiSlightLossHint,
            child: DecimalField(
              label: l10n.settingKpiSlightLoss,
              tenths: settings.slightLossGrams ~/ 100,
              min: settings.slightLossRange.min ~/ 100,
              max: settings.slightLossRange.max ~/ 100,
              unit: 'kg',
              onChanged: (tenths) =>
                  onChanged((s) => s.withSlightLoss(tenths * 100)),
            ),
          ),
          SettingsRow(
            label: l10n.settingKpiPeriod,
            child: NumberStepper(
              label: l10n.settingKpiWeightPeriod,
              value: settings.weightPeriodWeeks,
              range: KpiSettings.periodRange,
              format: l10n.settingKpiWeeks,
              onChanged: (weeks) => onChanged((s) => s.withWeightPeriod(weeks)),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.settingKpiWeighDays,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: AppColors.ink,
                      ),
                    ),
                    Text(
                      l10n.settingKpiWeighDaysNote,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
              WeekdayPicker(
                label: l10n.settingKpiWeighDays,
                selected: settings.weighDays,
                // On or off as the user sees it now, so the change can be
                // made again to the stored settings with the same outcome.
                onToggled: (weekday) {
                  final on = !settings.weighDays.contains(weekday);
                  onChanged((s) => s.withWeighDay(weekday, on: on));
                },
              ),
            ],
          ),
        ],
      ),
      SettingsGroup(
        title: l10n.settingKpiWaist,
        note: l10n.settingKpiWaistNote(
          formatCm(settings.waistLossMinMm, locale),
          formatCm(settings.waistLossMaxMm, locale),
          settings.waistPeriodWeeks,
          threshold,
        ),
        children: [
          SettingsRow(
            label: l10n.settingKpiPeriod,
            child: NumberStepper(
              label: l10n.settingKpiWaistPeriod,
              value: settings.waistPeriodWeeks,
              range: KpiSettings.periodRange,
              format: l10n.settingKpiWeeks,
              onChanged: (weeks) => onChanged((s) => s.withWaistPeriod(weeks)),
            ),
          ),
          SettingsRow(
            label: l10n.settingKpiLossMinimum,
            child: DecimalField(
              label: l10n.settingKpiLossMinimum,
              tenths: settings.waistLossMinMm,
              min: settings.waistLossMinRange.min,
              max: settings.waistLossMinRange.max,
              unit: 'cm',
              onChanged: (mm) => onChanged((s) => s.withWaistLossMin(mm)),
            ),
          ),
          SettingsRow(
            label: l10n.settingKpiLossMaximum,
            child: DecimalField(
              label: l10n.settingKpiLossMaximum,
              tenths: settings.waistLossMaxMm,
              min: settings.waistLossMaxRange.min,
              max: settings.waistLossMaxRange.max,
              unit: 'cm',
              onChanged: (mm) => onChanged((s) => s.withWaistLossMax(mm)),
            ),
          ),
          SettingsRow(
            label: l10n.settingKpiMeasureEvery,
            hint: l10n.settingKpiMeasurementReminder,
            child: NumberStepper(
              label: l10n.settingKpiWaistEvery,
              value: settings.waistEveryDays,
              range: KpiSettings.everyDaysRange,
              format: l10n.settingKpiDays,
              onChanged: (days) => onChanged((s) => s.withWaistEvery(days)),
            ),
          ),
        ],
      ),
      SettingsGroup(
        title: l10n.settingKpiCircumferences,
        note: l10n.settingKpiCircumferencesNote(
          formatCm(settings.circumferenceGainMinMm, locale),
          formatCm(settings.circumferenceGainMaxMm, locale),
          settings.circumferencePeriodWeeks,
          threshold,
        ),
        children: [
          SettingsRow(
            label: l10n.settingKpiGainMinimum,
            child: DecimalField(
              label: l10n.settingKpiGainMinimum,
              tenths: settings.circumferenceGainMinMm,
              min: settings.circumferenceGainMinRange.min,
              max: settings.circumferenceGainMinRange.max,
              unit: 'cm',
              onChanged: (mm) =>
                  onChanged((s) => s.withCircumferenceGainMin(mm)),
            ),
          ),
          SettingsRow(
            label: l10n.settingKpiGainMaximum,
            child: DecimalField(
              label: l10n.settingKpiGainMaximum,
              tenths: settings.circumferenceGainMaxMm,
              min: settings.circumferenceGainMaxRange.min,
              max: settings.circumferenceGainMaxRange.max,
              unit: 'cm',
              onChanged: (mm) =>
                  onChanged((s) => s.withCircumferenceGainMax(mm)),
            ),
          ),
          SettingsRow(
            label: l10n.settingKpiPeriod,
            child: NumberStepper(
              label: l10n.settingKpiCircumferencesPeriod,
              value: settings.circumferencePeriodWeeks,
              range: KpiSettings.circumferencePeriodRange,
              format: l10n.settingKpiWeeks,
              onChanged: (weeks) =>
                  onChanged((s) => s.withCircumferencePeriod(weeks)),
            ),
          ),
          SettingsRow(
            label: l10n.settingKpiMeasureEvery,
            hint: l10n.settingKpiMeasurementReminder,
            child: NumberStepper(
              label: l10n.settingKpiCircumferencesEvery,
              value: settings.circumferenceEveryDays,
              range: KpiSettings.everyDaysRange,
              format: l10n.settingKpiDays,
              onChanged: (days) =>
                  onChanged((s) => s.withCircumferenceEvery(days)),
            ),
          ),
        ],
      ),
      SettingsGroup(
        title: l10n.settingKpiProgressPhotos,
        note: l10n.settingKpiProgressPhotosNote,
        children: [
          SettingsRow(
            label: l10n.settingKpiShowPhotos,
            child: SettingsSwitch(
              label: l10n.settingKpiShowPhotos,
              value: settings.showPreviousPhotos,
              onChanged: (shown) =>
                  onChanged((s) => s.copyWith(showPreviousPhotos: shown)),
            ),
          ),
          SettingsRow(
            label: l10n.settingKpiPhotosEvery,
            hint: l10n.settingKpiMeasurementReminder,
            child: NumberStepper(
              label: l10n.settingKpiPhotosEvery,
              value: settings.photosEveryDays,
              range: KpiSettings.everyDaysRange,
              format: l10n.settingKpiDays,
              onChanged: (days) => onChanged((s) => s.withPhotosEvery(days)),
            ),
          ),
        ],
      ),
    ];
  }
}
