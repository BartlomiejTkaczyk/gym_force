import 'package:health_force_mockup/features/setting/domain/entities/kpi_settings.dart';
import 'package:health_force_mockup/features/setting/presentation/formatters/kpi_settings_format.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:health_force_mockup/shared/ui/app_background.dart';
import 'package:health_force_mockup/shared/ui/screen_header.dart';
import 'package:health_force_mockup/shared/ui/settings/date_field.dart';
import 'package:health_force_mockup/shared/ui/settings/decimal_field.dart';
import 'package:health_force_mockup/shared/ui/settings/number_stepper.dart';
import 'package:health_force_mockup/shared/ui/settings/settings_group.dart';
import 'package:health_force_mockup/shared/ui/settings/settings_load_error.dart';
import 'package:health_force_mockup/shared/ui/settings/settings_row.dart';
import 'package:health_force_mockup/shared/ui/settings/settings_switch.dart';
import 'package:health_force_mockup/shared/ui/settings/weekday_picker.dart';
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
                ScreenHeader(title: 'KPI', onBack: onBack),
                if (settings != null)
                  ..._groups(settings)
                else if (failed)
                  SettingsLoadError(onRetry: onRetry),
              ],
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _groups(KpiSettings settings) => [
    SettingsGroup(
      title: 'Plan',
      note:
          'Od tego dnia strona KPI liczy 12 tygodni planu i podsumowania po '
          'tygodniu 4, 8 i 12.',
      children: [
        SettingsRow(
          label: 'Start planu',
          hint: 'dzień pierwszych pomiarów',
          child: DateField(
            label: 'Start planu',
            date: settings.planStartDate,
            firstDate: DateTime(today.year - 2, today.month, today.day),
            lastDate: DateTime(today.year + 1, today.month, today.day),
            onChanged: (date) => onChanged((s) => s.withPlanStart(date)),
          ),
        ),
      ],
    ),
    SettingsGroup(
      title: 'Waga',
      note:
          'Cel: stała waga albo lekki spadek. Średnią z tygodnia porównuje '
          'się ze średnią sprzed ${formatWeeks(settings.weightPeriodWeeks)}: '
          'zmiana do ± ${formatKg(settings.steadyWeightGrams)} kg to waga '
          'stała, spadek do ${formatKg(settings.slightLossGrams)} kg – lekki '
          'spadek, większy – „za szybko”, wzrost o ponad '
          '${formatKg(settings.steadyWeightGrams)} kg – „wzrost”.',
      children: [
        SettingsRow(
          label: 'Stała waga',
          hint: 'średnia zmienia się najwyżej o ±',
          child: DecimalField(
            label: 'Stała waga',
            tenths: settings.steadyWeightGrams ~/ 100,
            min: settings.steadyWeightRange.min ~/ 100,
            max: settings.steadyWeightRange.max ~/ 100,
            unit: 'kg',
            onChanged: (tenths) =>
                onChanged((s) => s.withSteadyWeight(tenths * 100)),
          ),
        ),
        SettingsRow(
          label: 'Lekki spadek',
          hint: 'średnia spada najwyżej o',
          child: DecimalField(
            label: 'Lekki spadek',
            tenths: settings.slightLossGrams ~/ 100,
            min: settings.slightLossRange.min ~/ 100,
            max: settings.slightLossRange.max ~/ 100,
            unit: 'kg',
            onChanged: (tenths) =>
                onChanged((s) => s.withSlightLoss(tenths * 100)),
          ),
        ),
        SettingsRow(
          label: 'Okres',
          child: NumberStepper(
            label: 'Okres porównania wagi',
            value: settings.weightPeriodWeeks,
            range: KpiSettings.periodRange,
            format: formatWeeks,
            onChanged: (weeks) => onChanged((s) => s.withWeightPeriod(weeks)),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Dni ważenia',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: AppColors.ink,
                    ),
                  ),
                  Text(
                    'Przewodnik: 3–4 razy w tygodniu, w stałe dni. Kafelek '
                    'przypomina w te dni.',
                    style: TextStyle(fontSize: 12, color: AppColors.inkMuted),
                  ),
                ],
              ),
            ),
            WeekdayPicker(
              label: 'Dni ważenia',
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
      title: 'Obwód w pasie',
      note:
          'Cel: spadek o ${formatCm(settings.waistLossMinMm)}–'
          '${formatCm(settings.waistLossMaxMm)} cm w '
          '${formatWeeks(settings.waistPeriodWeeks)} Mniej to „za wolno”, '
          'więcej – „za szybko”. Zmiana mniejsza niż 0,5 cm to brak zmiany.',
      children: [
        SettingsRow(
          label: 'Okres',
          child: NumberStepper(
            label: 'Okres porównania talii',
            value: settings.waistPeriodWeeks,
            range: KpiSettings.periodRange,
            format: formatWeeks,
            onChanged: (weeks) => onChanged((s) => s.withWaistPeriod(weeks)),
          ),
        ),
        SettingsRow(
          label: 'Spadek co najmniej',
          child: DecimalField(
            label: 'Spadek co najmniej',
            tenths: settings.waistLossMinMm,
            min: settings.waistLossMinRange.min,
            max: settings.waistLossMinRange.max,
            unit: 'cm',
            onChanged: (mm) => onChanged((s) => s.withWaistLossMin(mm)),
          ),
        ),
        SettingsRow(
          label: 'Spadek co najwyżej',
          child: DecimalField(
            label: 'Spadek co najwyżej',
            tenths: settings.waistLossMaxMm,
            min: settings.waistLossMaxRange.min,
            max: settings.waistLossMaxRange.max,
            unit: 'cm',
            onChanged: (mm) => onChanged((s) => s.withWaistLossMax(mm)),
          ),
        ),
        SettingsRow(
          label: 'Pomiar co',
          hint: 'kafelek przypomni o kolejnym',
          child: NumberStepper(
            label: 'Pomiar talii co',
            value: settings.waistEveryDays,
            range: KpiSettings.everyDaysRange,
            format: formatDays,
            onChanged: (days) => onChanged((s) => s.withWaistEvery(days)),
          ),
        ),
      ],
    ),
    SettingsGroup(
      title: 'Ramię, klatka i udo',
      note:
          'Cel: bez spadku, najlepiej '
          '+${formatCm(settings.circumferenceGainMinMm)}–'
          '${formatCm(settings.circumferenceGainMaxMm)} cm w '
          '${formatWeeks(settings.circumferencePeriodWeeks)} Ostatni pomiar '
          'porównuje się z tym sprzed wybranego okresu (dopóki historia jest '
          'krótsza – z pierwszym). Zmiana mniejsza niż 0,5 cm to brak zmiany.',
      children: [
        SettingsRow(
          label: 'Wzrost najlepiej od',
          child: DecimalField(
            label: 'Wzrost najlepiej od',
            tenths: settings.circumferenceGainMinMm,
            min: settings.circumferenceGainMinRange.min,
            max: settings.circumferenceGainMinRange.max,
            unit: 'cm',
            onChanged: (mm) => onChanged((s) => s.withCircumferenceGainMin(mm)),
          ),
        ),
        SettingsRow(
          label: 'Wzrost najlepiej do',
          child: DecimalField(
            label: 'Wzrost najlepiej do',
            tenths: settings.circumferenceGainMaxMm,
            min: settings.circumferenceGainMaxRange.min,
            max: settings.circumferenceGainMaxRange.max,
            unit: 'cm',
            onChanged: (mm) => onChanged((s) => s.withCircumferenceGainMax(mm)),
          ),
        ),
        SettingsRow(
          label: 'Okres',
          child: NumberStepper(
            label: 'Okres porównania obwodów',
            value: settings.circumferencePeriodWeeks,
            range: KpiSettings.circumferencePeriodRange,
            format: formatWeeks,
            onChanged: (weeks) =>
                onChanged((s) => s.withCircumferencePeriod(weeks)),
          ),
        ),
        SettingsRow(
          label: 'Pomiar co',
          hint: 'kafelek przypomni o kolejnym',
          child: NumberStepper(
            label: 'Pomiar obwodów co',
            value: settings.circumferenceEveryDays,
            range: KpiSettings.everyDaysRange,
            format: formatDays,
            onChanged: (days) =>
                onChanged((s) => s.withCircumferenceEvery(days)),
          ),
        ),
      ],
    ),
    SettingsGroup(
      title: 'Zdjęcia sylwetki',
      note:
          'Domyślnie wyłączone: zdjęcia w pełnym widoku KPI są zasłonięte, '
          'dopóki ich nie odsłonisz.',
      children: [
        SettingsRow(
          label: 'Pokazuj poprzednie zdjęcia',
          child: SettingsSwitch(
            label: 'Pokazuj poprzednie zdjęcia',
            value: settings.showPreviousPhotos,
            onChanged: (shown) =>
                onChanged((s) => s.copyWith(showPreviousPhotos: shown)),
          ),
        ),
        SettingsRow(
          label: 'Zdjęcia co',
          hint: 'kafelek przypomni o kolejnym',
          child: NumberStepper(
            label: 'Zdjęcia co',
            value: settings.photosEveryDays,
            range: KpiSettings.everyDaysRange,
            format: formatDays,
            onChanged: (days) => onChanged((s) => s.withPhotosEvery(days)),
          ),
        ),
      ],
    ),
  ];
}
