import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_force_mockup/features/sleep/domain/entities/night.dart';

part 'night_state.freezed.dart';

/// The nights the night card works with.
@freezed
abstract class NightState with _$NightState {
  const factory NightState({
    /// The night going on: "Zaczynam sen" pressed, "Wstaję" not yet.
    Night? current,

    /// The night that ended last.
    Night? last,

    /// The night that ended before [last]. Kept from "Wstaję" until the
    /// rating, so "Jeszcze śpię" can bring it back.
    Night? previous,
  }) = _NightState;
}
