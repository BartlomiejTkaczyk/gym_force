/// Counting in calendar days, free of the hour a clock change takes or adds.
extension CalendarDay on DateTime {
  /// Midnight of the day [days] after this one.
  DateTime plusDays(int days) => DateTime(year, month, day + days);

  /// The calendar days from this day to [other]; negative when [other] is
  /// earlier.
  int daysUntil(DateTime other) => DateTime.utc(
    other.year,
    other.month,
    other.day,
  ).difference(DateTime.utc(year, month, day)).inDays;

  /// Whether this moment and [other] are on the same calendar day.
  bool isSameDay(DateTime other) =>
      year == other.year && month == other.month && day == other.day;
}
