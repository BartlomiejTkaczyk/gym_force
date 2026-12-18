import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gym_force/features/sleep/domain/entities/night.dart';

part 'night_state.freezed.dart';

/// The nights the Sleep Tiles work with.
@freezed
abstract class NightState with _$NightState {
  const factory NightState({
    /// The night going on: "Going to sleep" pressed, "Getting up" not yet.
    Night? current,

    /// The nights that belong to the last [recentCount] days or to
    /// tomorrow, by when they ended, oldest first.
    @Default(<Night>[]) List<Night> ended,
  }) = _NightState;

  const NightState._();

  /// How many days "Ostatnie 7 nocy" shows: today and the six before.
  static const recentCount = 7;

  /// From when the nights of the last [recentCount] days up to [today] end.
  static DateTime recentSince(DateTime today) => DateTime(
    today.year,
    today.month,
    today.day - recentCount,
    Night.nextDayHour,
  );

  /// Every night here: the ended ones, then the one going on.
  List<Night> get all => [...ended, ?current];

  /// The night that belongs to [date]: the one that ended last on it.
  Night? endedOn(DateTime date) => ended
      .where((night) => _isSameDay(night.day, date))
      .lastOrNull;

  /// The state of [nights]: of those still going on the one started last is
  /// [current]; the others are left out.
  static NightState of(Iterable<Night> nights) {
    Night? current;
    final ended = <Night>[];
    for (final night in nights) {
      if (night.wokeAt != null) {
        ended.add(night);
      } else if (current == null || night.markedAt.isAfter(current.markedAt)) {
        current = night;
      }
    }
    ended.sort((a, b) => a.wokeAt!.compareTo(b.wokeAt!));
    return NightState(current: current, ended: ended);
  }

  static bool _isSameDay(DateTime? a, DateTime b) =>
      a != null && a.year == b.year && a.month == b.month && a.day == b.day;
}
