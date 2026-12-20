import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gym_force/features/sleep/domain/enums/sleep_rating.dart';

part 'night.freezed.dart';

/// One night: from "Going to sleep" to "Getting up", or typed in by hand, and how it
/// felt.
@freezed
abstract class Night with _$Night {
  const factory Night({
    required String id,

    /// When "Going to sleep" was pressed. A night typed in by hand whole has its
    /// time of falling asleep here; one typed in without waking up, the
    /// moment it was typed in.
    required DateTime markedAt,

    /// When the user fell asleep, typed in by hand or moved with "−10" and
    /// "+10". It replaces the time counted from [markedAt].
    DateTime? typedAsleepAt,

    /// When the user woke up; null while the night goes on.
    DateTime? wokeAt,

    /// How the night felt; null until the user says.
    SleepRating? rating,
  }) = _Night;

  const Night._();

  /// Below this share of the sleep goal a night was too short.
  static const shortShare = 0.85;

  /// A night going on this long was forgotten: it goes away, as if
  /// cancelled.
  static const forgottenAfter = Duration(hours: 20);

  /// From this hour on, a night that ends belongs to the next day: from then
  /// on the night card is about the night to come.
  static const nextDayHour = 14;

  /// The day a night that ends at [at] belongs to: that day, or the next one
  /// from [nextDayHour] on.
  static DateTime dayOf(DateTime at) =>
      DateTime(at.year, at.month, at.day + (at.hour >= nextDayHour ? 1 : 0));

  /// The day this night belongs to; null while it goes on.
  DateTime? get day => switch (wokeAt) {
    final wokeAt? => dayOf(wokeAt),
    null => null,
  };

  /// When this night goes away if it is still going on.
  DateTime get forgottenAt => markedAt.add(forgottenAfter);

  /// When sleep starts or started: typed in by hand, or [latency] after
  /// "Going to sleep". It may still be ahead.
  DateTime plannedAsleepAt(Duration latency) =>
      typedAsleepAt ?? markedAt.add(latency);

  /// When sleep started, by [end]: waking up, or now while the night goes
  /// on. Up before falling asleep, there was no sleep: it starts at [end].
  DateTime asleepAt(Duration latency, {required DateTime end}) {
    final planned = plannedAsleepAt(latency);
    return planned.isAfter(end) ? end : planned;
  }

  /// Minutes of sleep from falling asleep until [end]: waking up, or now
  /// while the night goes on.
  int sleptMinutes(Duration latency, {required DateTime end}) =>
      end.difference(asleepAt(latency, end: end)).inMinutes;
}
