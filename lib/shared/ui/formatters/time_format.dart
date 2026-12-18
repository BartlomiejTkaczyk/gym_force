import 'package:material_ui/material_ui.dart';

/// Minutes since midnight as a clock time, e.g. 1080 → "18:00",
/// 450 → "7:30".
String formatMinuteOfDay(int minuteOfDay) {
  final hours = minuteOfDay ~/ 60;
  final minutes = (minuteOfDay % 60).toString().padLeft(2, '0');
  return '$hours:$minutes';
}

/// Formats minutes since midnight like the localised Material time picker.
String formatLocalTimeOfDay(BuildContext context, int minuteOfDay) => TimeOfDay(
  hour: minuteOfDay ~/ 60,
  minute: minuteOfDay % 60,
).format(context);
