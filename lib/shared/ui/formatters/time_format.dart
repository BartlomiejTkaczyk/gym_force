import 'package:material_ui/material_ui.dart';

/// Minutes since midnight, wrapping at midnight, in the time picker's format.
String formatLocalTimeOfDay(BuildContext context, int minuteOfDay) {
  final minute = minuteOfDay % (24 * 60);
  return TimeOfDay(hour: minute ~/ 60, minute: minute % 60).format(context);
}

/// The time of a moment, in the same format as the time picker.
String formatLocalClock(BuildContext context, DateTime moment) =>
    TimeOfDay.fromDateTime(moment).format(context);
