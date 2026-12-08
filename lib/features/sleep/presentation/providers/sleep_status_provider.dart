import 'package:health_force_mockup/features/sleep/domain/entities/night.dart';
import 'package:health_force_mockup/features/sleep/domain/entities/sleep_targets.dart';
import 'package:health_force_mockup/features/sleep/presentation/providers/recent_nights_provider.dart';
import 'package:health_force_mockup/features/sleep/presentation/providers/sleep_targets_provider.dart';
import 'package:health_force_mockup/features/sleep/presentation/view_models/night_view_model.dart';
import 'package:health_force_mockup/shared/clock/today_provider.dart';
import 'package:health_force_mockup/shared/day_areas/day_area.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sleep_status_provider.g.dart';

/// The status of the Sleep Area on [date], shown by its Pebble.
///
/// Today: in progress while a night goes on, otherwise how last night went
/// against the goal. An earlier day: how its night went. No night yet: it
/// needs an action.
@riverpod
Future<DayAreaStatus> sleepStatus(Ref ref, DateTime date) {
  final targets = ref.watch(sleepTargetsProvider);
  if (_isSameDay(date, ref.watch(todayProvider))) {
    final nights = ref.watch(nightViewModelProvider);
    if (nights.current != null) return Future.value(DayAreaStatus.active);
    return Future.value(_statusOf(nights.last, targets));
  }

  final night = ref
      .watch(recentNightsProvider)
      .where((night) => _isSameDay(night.wokeAt, date))
      .firstOrNull;
  return Future.value(_statusOf(night, targets));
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
