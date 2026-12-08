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

/// A stopwatch reading, e.g. "14:57" or "1:04:07".
String formatStopwatch(Duration elapsed) {
  final seconds = elapsed.isNegative ? 0 : elapsed.inSeconds;
  final hours = seconds ~/ 3600;
  final minutes = seconds % 3600 ~/ 60;
  final rest = _twoDigits(seconds % 60);
  return hours > 0 ? '$hours:${_twoDigits(minutes)}:$rest' : '$minutes:$rest';
}

String _twoDigits(int value) => value.toString().padLeft(2, '0');
