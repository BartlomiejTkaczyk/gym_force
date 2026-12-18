import 'package:gym_force/shared/l10n/l10n.dart';

/// Formats hours and minutes, omitting a zero component when possible.
String formatDurationMinutes(int minutes, AppLocalizations l10n) {
  final hours = minutes ~/ 60;
  final rest = minutes % 60;
  if (hours == 0) return l10n.commonDurationMinutes(rest);
  if (rest == 0) return l10n.commonDurationHours(hours);
  return l10n.commonDurationHoursAndMinutes(hours, rest);
}
