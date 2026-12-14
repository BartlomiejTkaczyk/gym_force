import 'package:gym_force/features/training/domain/entities/week_plan.dart';
import 'package:gym_force/features/training/domain/enums/week_training_status.dart';
import 'package:gym_force/features/training/presentation/view_models/week_plan_view_model.dart';
import 'package:gym_force/shared/clock/today_provider.dart';
import 'package:gym_force/shared/day_areas/day_area.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'training_status_provider.g.dart';

/// The status of Trening on [date]: how the training of that day stands.
///
/// A training still ahead needs an action only today. A day without a
/// training needs nothing.
@riverpod
AsyncValue<DayAreaStatus> trainingStatus(Ref ref, DateTime date) {
  final today = ref.watch(todayProvider);
  final week = ref.watch(weekPlanViewModelProvider(WeekPlan.startOf(date)));

  if (week case AsyncError(:final error, :final stackTrace)) {
    return AsyncError(error, stackTrace);
  }
  final plan = week.value;
  if (plan == null) return const AsyncLoading();

  return AsyncData(switch (plan.trainingOn(date.weekday)?.status) {
    null => DayAreaStatus.none,
    WeekTrainingStatus.planned =>
      date.isAtSameMomentAs(today) ? DayAreaStatus.todo : DayAreaStatus.none,
    WeekTrainingStatus.active => DayAreaStatus.active,
    WeekTrainingStatus.done => DayAreaStatus.done,
    WeekTrainingStatus.missed => DayAreaStatus.missed,
  });
}
