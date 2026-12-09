import 'dart:async';

import 'package:flutter/widgets.dart';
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

/// By this hour the night of the day should have ended.
const _dueHour = 10;

/// The status of the Sleep Area on [date], shown by its Pebble.
///
/// A day goes by the night that ended on it: done when it reached
/// [Night.shortShare] of the goal, missed when shorter. A past day without
/// such a night was missed. Today, until [_dueHour], a night going on is in
/// progress and without one there is nothing to do; from [_dueHour] on, the
/// night needs an action.
@riverpod
Future<DayAreaStatus> sleepStatus(Ref ref, DateTime date) async {
  final targets = ref.watch(sleepTargetsProvider.future);
  if (!_isSameDay(date, ref.watch(todayProvider))) {
    final night = ref.watch(nightEndedOnProvider(date).future);
    return _statusOf(await night, await targets) ?? DayAreaStatus.missed;
  }

  final now = DateTime.now();
  final due = DateTime(date.year, date.month, date.day, _dueHour);
  if (now.isBefore(due)) {
    final atDue = Timer(due.difference(now), ref.invalidateSelf);
    // Timers do not run while the app is in the background.
    final lifecycle = AppLifecycleListener(onResume: ref.invalidateSelf);
    ref.onDispose(() {
      atDue.cancel();
      lifecycle.dispose();
    });
  }

  final nights = ref.watch(nightViewModelProvider.future);
  final NightState(:current, :ended) = await nights;
  final night = ended.where((night) => _isSameDay(night.wokeAt, date)).lastOrNull;
  final status = _statusOf(night, await targets);
  if (status != null) return status;
  if (!now.isBefore(due)) return DayAreaStatus.todo;
  return current != null ? DayAreaStatus.active : DayAreaStatus.none;
}

bool _isSameDay(DateTime? a, DateTime b) =>
    a != null && a.year == b.year && a.month == b.month && a.day == b.day;

/// How [night] went against the goal; null without a night that ended.
DayAreaStatus? _statusOf(Night? night, SleepTargets targets) {
  final wokeAt = night?.wokeAt;
  if (night == null || wokeAt == null) return null;
  final minutes = night.sleptMinutes(targets.latency, end: wokeAt);
  return minutes >= targets.goalMinutes * Night.shortShare
      ? DayAreaStatus.done
      : DayAreaStatus.missed;
}
