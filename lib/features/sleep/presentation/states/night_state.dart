import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_force_mockup/features/sleep/domain/entities/night.dart';

part 'night_state.freezed.dart';

/// The nights the Sleep Tiles work with.
@freezed
abstract class NightState with _$NightState {
  const factory NightState({
    /// The night going on: "Zaczynam sen" pressed, "Wstaję" not yet.
    Night? current,

    /// The nights that have ended, oldest first: the last [recentCount] at
    /// most.
    @Default(<Night>[]) List<Night> ended,
  }) = _NightState;

  const NightState._();

  /// How many ended nights are kept: those of "Ostatnie 7 nocy".
  static const recentCount = 7;

  /// The night that ended last.
  Night? get last => ended.lastOrNull;

  /// The state of [latest], the newest nights oldest first.
  static NightState of(List<Night> latest) {
    final newest = latest.lastOrNull;
    final ended = [
      for (final night in latest)
        if (night.wokeAt != null) night,
    ];
    return NightState(
      current: newest != null && newest.wokeAt == null ? newest : null,
      ended: ended.length > recentCount
          ? ended.sublist(ended.length - recentCount)
          : ended,
    );
  }
}
