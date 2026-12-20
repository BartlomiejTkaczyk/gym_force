import 'dart:math' as math;

import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:intl/intl.dart';

/// Formats hours and minutes, omitting a zero component when possible.
String formatDurationMinutes(int minutes, AppLocalizations l10n) {
  final hours = minutes ~/ 60;
  final rest = minutes % 60;
  if (hours == 0) return l10n.commonDurationMinutes(rest);
  if (rest == 0) return l10n.commonDurationHours(hours);
  return l10n.commonDurationHoursAndMinutes(hours, rest);
}

/// A timer's minutes and seconds. A countdown can show hours and always
/// uses two digits for its minutes, so the display doesn't jump.
String formatTimer(int seconds, String locale, {bool showHours = false}) {
  final total = math.max(0, seconds);
  final twoDigits = NumberFormat('00', locale);
  final whole = NumberFormat('0', locale);
  final rest = twoDigits.format(total % 60);
  if (!showHours) return '${whole.format(total ~/ 60)}:$rest';

  final hours = total ~/ 3600;
  final minutes = twoDigits.format(total % 3600 ~/ 60);
  return hours > 0 ? '${whole.format(hours)}:$minutes:$rest' : '$minutes:$rest';
}
