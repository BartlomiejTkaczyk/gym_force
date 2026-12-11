import 'package:health_force_mockup/features/kpi/domain/values/calendar_day.dart';

/// A stretch of time whose measurements are read against one of them, the
/// [reference].
class ReferencePeriod<T> {
  const ReferencePeriod({
    required this.reference,
    required this.from,
    required this.to,
  });

  final T reference;

  /// The day of the reference.
  final DateTime from;

  /// Where the period ends: the day of the next reference, or for the last
  /// period the day it runs out, or the last measurement if that is later.
  final DateTime to;
}

/// The reference periods of [list] (oldest first, with [dateOf] giving a
/// measurement's day): the first measurement is a reference, then the first
/// one at least [periodDays] after it, and so on.
List<ReferencePeriod<T>> referencePeriodsOf<T>(
  List<T> list,
  DateTime Function(T entry) dateOf, {
  required int periodDays,
}) {
  final periods = <ReferencePeriod<T>>[];
  var index = 0;
  while (index < list.length) {
    final reference = list[index];
    final from = dateOf(reference);
    final runsOut = from.plusDays(periodDays);
    final next = list.indexWhere(
      (entry) => !dateOf(entry).isBefore(runsOut),
      index + 1,
    );
    if (next == -1) {
      final last = dateOf(list.last);
      periods.add(
        ReferencePeriod(
          reference: reference,
          from: from,
          to: last.isAfter(runsOut) ? last : runsOut,
        ),
      );
      break;
    }
    periods.add(
      ReferencePeriod(reference: reference, from: from, to: dateOf(list[next])),
    );
    index = next;
  }
  return periods;
}
