/// Minutes as a duration, e.g. "7 h 20 min", "8 h", "45 min".
String formatDuration(int minutes) {
  final hours = minutes ~/ 60;
  final rest = minutes % 60;
  if (hours == 0) return '$rest min';
  return rest == 0 ? '$hours h' : '$hours h $rest min';
}

/// A moment's time of day as on a clock, e.g. "06:50".
String formatClock(DateTime at) =>
    '${_twoDigits(at.hour)}:${_twoDigits(at.minute)}';

/// Minutes from midnight as on a clock, e.g. 410 → "06:50"; past midnight
/// they go round, 1500 → "01:00".
String formatMinuteClock(int minute) {
  final inDay = minute % (24 * 60);
  return '${_twoDigits(inDay ~/ 60)}:${_twoDigits(inDay % 60)}';
}

/// A countdown, whole seconds rounded up, e.g. "14:57", "04:57" or
/// "1:04:07".
String formatCountdown(Duration left) {
  final seconds = left.isNegative ? 0 : (left.inMilliseconds / 1000).ceil();
  final hours = seconds ~/ 3600;
  final minutes = _twoDigits(seconds % 3600 ~/ 60);
  final rest = _twoDigits(seconds % 60);
  return hours > 0 ? '$hours:$minutes:$rest' : '$minutes:$rest';
}

String _twoDigits(int value) => value.toString().padLeft(2, '0');
