import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_force_mockup/features/sleep/domain/enums/sleep_rating.dart';

part 'night.freezed.dart';

/// One night: from "Zaczynam sen" to "Wstaję", and how it felt.
@freezed
abstract class Night with _$Night {
  const factory Night({
    required String id,

    /// When "Zaczynam sen" was pressed.
    required DateTime markedAt,

    /// When the user fell asleep, typed in by hand. It replaces the time
    /// counted from [markedAt].
    DateTime? typedAsleepAt,

    /// When "Wstaję" was pressed; null while the night goes on.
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

  /// When this night goes away if it is still going on.
  DateTime get forgottenAt => markedAt.add(forgottenAfter);

  /// When sleep started: typed in by hand, or [latency] after "Zaczynam sen".
  /// Woken up before that, there was no sleep: it starts at [end].
  DateTime asleepAt(Duration latency, {required DateTime end}) {
    final typed = typedAsleepAt;
    if (typed != null) return typed;
    final counted = markedAt.add(latency);
    return counted.isAfter(end) ? end : counted;
  }

  /// Minutes of sleep from falling asleep until [end]: waking up, or now
  /// while the night goes on.
  int sleptMinutes(Duration latency, {required DateTime end}) {
    final minutes = end.difference(asleepAt(latency, end: end)).inMinutes;
    return minutes < 0 ? 0 : minutes;
  }
}
