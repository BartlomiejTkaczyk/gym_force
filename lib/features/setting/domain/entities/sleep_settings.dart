import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_force_mockup/core/values/stepped_range.dart';

part 'sleep_settings.freezed.dart';

/// The user's sleep goal and how long falling asleep usually takes.
@freezed
abstract class SleepSettings with _$SleepSettings {
  const factory SleepSettings({
    required int goalMinutes,
    required int fallAsleepMinutes,
  }) = _SleepSettings;

  const SleepSettings._();

  /// The settings until the user changes them.
  static const initial = SleepSettings(goalMinutes: 480, fallAsleepMinutes: 15);

  /// 4 to 12 hours, in 15-minute steps.
  static const goalRange = SteppedRange(min: 240, max: 720, step: 15);

  /// Up to 90 minutes, in 5-minute steps.
  static const fallAsleepRange = SteppedRange(min: 0, max: 90, step: 5);

  /// The settings with a new goal, kept in [goalRange].
  SleepSettings withGoal(int minutes) =>
      copyWith(goalMinutes: goalRange.clamp(minutes));

  /// The settings with a new time to fall asleep, kept in [fallAsleepRange].
  SleepSettings withFallAsleep(int minutes) =>
      copyWith(fallAsleepMinutes: fallAsleepRange.clamp(minutes));
}
