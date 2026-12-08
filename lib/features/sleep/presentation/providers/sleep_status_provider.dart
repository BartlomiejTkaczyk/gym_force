import 'package:health_force_mockup/features/sleep/domain/entities/night.dart';
import 'package:health_force_mockup/features/sleep/domain/entities/sleep_targets.dart';
import 'package:health_force_mockup/features/sleep/presentation/providers/night_ended_on_provider.dart';
import 'package:health_force_mockup/features/sleep/presentation/providers/sleep_targets_provider.dart';
import 'package:health_force_mockup/features/sleep/presentation/states/night_state.dart';
import 'package:health_force_mockup/features/sleep/presentation/view_models/night_view_model.dart';
import 'package:health_force_mockup/shared/clock/today_provider.dart';
import 'package:health_force_mockup/shared/day_areas/day_area.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sleep_status_provider.g.dart';

/// The status of the Sleep Area on [date], shown by its Pebble.
///
/// A day goes by the night the user woke up from that day: done when it
/// reached [Night.shortShare] of the goal, missed when shorter. No such night
/// yet: it needs an action. Today it is in progress while a night goes on.
@riverpod
Future<DayAreaStatus> sleepStatus(Ref ref, DateTime date) async {
  final targets = ref.watch(sleepTargetsProvider.future);
  if (!_isSameDay(date, ref.watch(todayProvider))) {
    final night = ref.watch(nightEndedOnProvider(date).future);
    return _statusOf(await night, await targets);
  }

  final nights = ref.watch(nightViewModelProvider.future);
  final NightState(:current, :ended) = await nights;
  if (current != null) return DayAreaStatus.active;
  final night = ended.where((night) => _isSameDay(night.wokeAt, date)).lastOrNull;
  return _statusOf(night, await targets);
}

bool _isSameDay(DateTime? a, DateTime b) =>
    a != null && a.year == b.year && a.month == b.month && a.day == b.day;

DayAreaStatus _statusOf(Night? night, SleepTargets targets) {
  final wokeAt = night?.wokeAt;
  if (night == null || wokeAt == null) return DayAreaStatus.todo;
  final minutes = night.sleptMinutes(targets.latency, end: wokeAt);
  return minutes >= targets.goalMinutes * Night.shortShare
      ? DayAreaStatus.done
      : DayAreaStatus.missed;
}
