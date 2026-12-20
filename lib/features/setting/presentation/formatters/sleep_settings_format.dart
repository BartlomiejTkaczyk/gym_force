import 'package:gym_force/features/setting/domain/entities/sleep_settings.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/ui/formatters/duration_format.dart';

/// The sleep goal and time to fall asleep on the Profile screen.
String formatSleepSettings(SleepSettings settings, AppLocalizations l10n) =>
    l10n.settingSleepSummary(
      formatDurationMinutes(settings.goalMinutes, l10n),
      l10n.commonDurationMinutes(settings.fallAsleepMinutes),
    );
