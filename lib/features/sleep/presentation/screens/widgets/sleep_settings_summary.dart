import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:health_force_mockup/features/sleep/presentation/formatters/sleep_duration_format.dart';
import 'package:health_force_mockup/features/sleep/presentation/view_models/sleep_settings_view_model.dart';

/// The sleep settings in one line, e.g. "8 h snu · zasypianie 15 min".
///
/// Takes its look from the surrounding text style. Shows nothing until the
/// settings are read.
class SleepSettingsSummary extends ConsumerWidget {
  const SleepSettingsSummary({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(sleepSettingsViewModelProvider).value;
    if (settings == null) return const SizedBox.shrink();

    return Text(
      '${formatSleepDuration(settings.goalMinutes)} snu · '
      'zasypianie ${settings.fallAsleepMinutes} min',
    );
  }
}
