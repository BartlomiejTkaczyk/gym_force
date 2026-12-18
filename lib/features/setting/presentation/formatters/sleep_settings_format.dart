import 'package:gym_force/features/setting/domain/entities/sleep_settings.dart';
import 'package:gym_force/shared/l10n/l10n.dart';

/// Minutes as shown in the sleep settings, e.g. "8 h", "7 h 45 min".
String formatSleepDuration(int minutes, AppLocalizations l10n) {
  final hours = minutes ~/ 60;
  final rest = minutes % 60;
  if (hours == 0) return l10n.settingSleepMinutes(rest);
  if (rest == 0) return l10n.settingSleepHours(hours);
  return l10n.settingSleepHoursAndMinutes(hours, rest);
}

/// The sleep goal and time to fall asleep on the Profile screen.
String formatSleepSettings(SleepSettings settings, AppLocalizations l10n) =>
    l10n.settingSleepSummary(
      formatSleepDuration(settings.goalMinutes, l10n),
      l10n.settingSleepMinutes(settings.fallAsleepMinutes),
    );
