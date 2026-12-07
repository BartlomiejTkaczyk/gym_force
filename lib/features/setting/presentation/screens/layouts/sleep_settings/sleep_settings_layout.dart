import 'package:health_force_mockup/features/setting/domain/entities/sleep_settings.dart';
import 'package:health_force_mockup/features/setting/presentation/formatters/sleep_settings_format.dart';
import 'package:health_force_mockup/shared/ui/app_background.dart';
import 'package:health_force_mockup/shared/ui/screen_header.dart';
import 'package:health_force_mockup/shared/ui/settings/number_stepper.dart';
import 'package:health_force_mockup/shared/ui/settings/settings_group.dart';
import 'package:health_force_mockup/shared/ui/settings/settings_load_error.dart';
import 'package:health_force_mockup/shared/ui/settings/settings_row.dart';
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
                ScreenHeader(title: 'Sen', onBack: onBack),
                if (settings != null) ...[
                  SettingsGroup(
                    children: [
                      SettingsRow(
                        label: 'Cel snu',
                        child: NumberStepper(
                          label: 'Cel snu',
                          value: settings.goalMinutes,
                          range: SleepSettings.goalRange,
                          format: formatSleepDuration,
                          onChanged: onGoalChanged,
                        ),
                      ),
                    ],
                  ),
                  SettingsGroup(
                    children: [
                      SettingsRow(
                        label: 'Czas zasypiania',
                        child: NumberStepper(
                          label: 'Czas zasypiania',
                          value: settings.fallAsleepMinutes,
                          range: SleepSettings.fallAsleepRange,
                          format: (minutes) => '$minutes min',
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
