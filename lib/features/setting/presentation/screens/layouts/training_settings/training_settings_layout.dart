import 'package:gym_force/features/setting/domain/entities/training_week.dart';
import 'package:gym_force/features/setting/presentation/formatters/training_week_format.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/ui/app_background.dart';
import 'package:gym_force/shared/ui/formatters/weekday_names.dart';
import 'package:gym_force/shared/ui/screen_header.dart';
import 'package:gym_force/shared/ui/settings/number_stepper.dart';
import 'package:gym_force/shared/ui/settings/settings_group.dart';
import 'package:gym_force/shared/ui/settings/settings_load_error.dart';
import 'package:gym_force/shared/ui/settings/settings_row.dart';
import 'package:gym_force/shared/ui/settings/time_field.dart';
import 'package:gym_force/shared/ui/settings/weekday_picker.dart';
import 'package:material_ui/material_ui.dart';

/// The composition of the training settings: the plan of the current week,
/// with the number of trainings, their days and the start time of each day.
///
/// Shows only the header while the [week] is being read, and a way to try
/// again when it [failed].
class TrainingSettingsLayout extends StatelessWidget {
  const TrainingSettingsLayout({
    super.key,
    required this.week,
    this.failed = false,
    required this.onTrainingCountChanged,
    required this.onDayToggled,
    required this.onStartTimeChanged,
    required this.onRetry,
    required this.onBack,
  });

  final TrainingWeek? week;
  final bool failed;
  final ValueChanged<int> onTrainingCountChanged;

  /// Called with the [DateTime.weekday] tapped.
  final ValueChanged<int> onDayToggled;

  /// Called with the day's [DateTime.weekday] and the new start time, in
  /// minutes since midnight.
  final void Function(int weekday, int minuteOfDay) onStartTimeChanged;
  final VoidCallback onRetry;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final week = this.week;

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
                ScreenHeader(
                  title: context.l10n.trainingAreaName,
                  onBack: onBack,
                ),
                if (week != null)
                  ..._weekGroups(context, week)
                else if (failed)
                  SettingsLoadError(onRetry: onRetry),
              ],
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _weekGroups(BuildContext context, TrainingWeek week) {
    final weekdays = WeekdayNames.of(context);

    return [
      SettingsGroup(
        title: context.l10n.settingTrainingThisWeek(
          formatWeekRange(week.start, context.l10n),
        ),
        note: context.l10n.settingTrainingNextWeekNote,
        children: [
          SettingsRow(
            label: context.l10n.settingTrainingCount,
            hint: context.l10n.settingTrainingCountHint,
            child: NumberStepper(
              label: context.l10n.settingTrainingCountLabel,
              value: week.trainingCount,
              range: week.trainingCountRange,
              format: (count) => '$count',
              onChanged: onTrainingCountChanged,
            ),
          ),
          WeekdayPicker(
            label: context.l10n.settingTrainingDays,
            selected: {for (final day in week.days) day.weekday},
            onToggled: onDayToggled,
          ),
        ],
      ),
      if (week.days.isNotEmpty)
        SettingsGroup(
          title: context.l10n.settingTrainingTimes,
          children: [
            for (final day in week.days)
              SettingsRow(
                label: _capitalized(weekdays.full(day.weekday)),
                child: TimeField(
                  label: context.l10n.settingTrainingDayTime(
                    weekdays.full(day.weekday),
                  ),
                  minuteOfDay: day.startMinuteOfDay,
                  onChanged: (minuteOfDay) =>
                      onStartTimeChanged(day.weekday, minuteOfDay),
                ),
              ),
          ],
        ),
    ];
  }
}

String _capitalized(String text) => text[0].toUpperCase() + text.substring(1);
