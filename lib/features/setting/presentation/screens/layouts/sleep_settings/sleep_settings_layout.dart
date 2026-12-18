import 'package:gym_force/features/setting/domain/entities/sleep_settings.dart';
import 'package:gym_force/features/setting/presentation/formatters/sleep_settings_format.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/ui/app_background.dart';
import 'package:gym_force/shared/ui/screen_header.dart';
import 'package:gym_force/shared/ui/settings/number_stepper.dart';
import 'package:gym_force/shared/ui/settings/settings_group.dart';
import 'package:gym_force/shared/ui/settings/settings_load_error.dart';
import 'package:gym_force/shared/ui/settings/settings_row.dart';
import 'package:material_ui/material_ui.dart';

/// The composition of the sleep settings: the sleep goal and the time it
/// takes to fall asleep.
///
/// Shows only the header while [settings] are being read, and a way to try
/// again when they [failed].
class SleepSettingsLayout extends StatelessWidget {
  const SleepSettingsLayout({
    super.key,
    required this.settings,
    this.failed = false,
    required this.onGoalChanged,
    required this.onFallAsleepChanged,
    required this.onRetry,
    required this.onBack,
  });

  final SleepSettings? settings;
  final bool failed;
  final ValueChanged<int> onGoalChanged;
  final ValueChanged<int> onFallAsleepChanged;
  final VoidCallback onRetry;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final settings = this.settings;
    final l10n = context.l10n;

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
                ScreenHeader(title: context.l10n.sleepAreaName, onBack: onBack),
                if (settings != null) ...[
                  SettingsGroup(
                    children: [
                      SettingsRow(
                        label: context.l10n.settingSleepGoal,
                        child: NumberStepper(
                          label: context.l10n.settingSleepGoal,
                          value: settings.goalMinutes,
                          range: SleepSettings.goalRange,
                          format: (minutes) =>
                              formatSleepDuration(minutes, l10n),
                          onChanged: onGoalChanged,
                        ),
                      ),
                    ],
                  ),
                  SettingsGroup(
                    children: [
                      SettingsRow(
                        label: context.l10n.settingSleepLatency,
                        child: NumberStepper(
                          label: context.l10n.settingSleepLatency,
                          value: settings.fallAsleepMinutes,
                          range: SleepSettings.fallAsleepRange,
                          format: l10n.settingSleepMinutes,
                          onChanged: onFallAsleepChanged,
                        ),
                      ),
                    ],
                  ),
                ] else if (failed)
                  SettingsLoadError(onRetry: onRetry),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
