import 'package:health_force_mockup/features/setting/domain/entities/sleep_settings.dart';

/// Minutes as shown in the sleep settings, e.g. "8 h", "7 h 45 min",
/// "15 min".
String formatSleepDuration(int minutes) {
  final hours = minutes ~/ 60;
  final rest = minutes % 60;
  if (hours == 0) return '$rest min';
  return rest == 0 ? '$hours h' : '$hours h $rest min';
}

/// The sleep settings in one line, e.g. "8 h snu · zasypianie 15 min".
String formatSleepSettings(SleepSettings settings) =>
    '${formatSleepDuration(settings.goalMinutes)} snu · '
    'zasypianie ${settings.fallAsleepMinutes} min';
