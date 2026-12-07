/// Minutes since midnight as a clock time, e.g. 1080 → "18:00",
/// 450 → "7:30".
String formatMinuteOfDay(int minuteOfDay) {
  final hours = minuteOfDay ~/ 60;
  final minutes = (minuteOfDay % 60).toString().padLeft(2, '0');
  return '$hours:$minutes';
}
