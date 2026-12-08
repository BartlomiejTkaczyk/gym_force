import 'package:freezed_annotation/freezed_annotation.dart';

part 'day_water.freezed.dart';

/// The water of one day: how much was drunk and the goal, as glasses of
/// [glassMl] each.
@freezed
abstract class DayWater with _$DayWater {
  const factory DayWater({
    required int drunkMl,
    required int goalGlasses,
    required int glassMl,
  }) = _DayWater;

  const DayWater._();

  /// The goal until the food settings are first changed: 8 glasses of
  /// 250 ml.
  static const initialGoalGlasses = 8;
  static const initialGlassMl = 250;

  /// The most one day can hold.
  static const maxMl = 10000;

  int get goalMl => goalGlasses * glassMl;

  /// Whether at least the goal was drunk.
  bool get goalReached => drunkMl >= goalMl;

  /// The day with [ml] drunk, kept between 0 and [maxMl].
  DayWater withDrunk(int ml) => copyWith(drunkMl: ml.clamp(0, maxMl));
}
