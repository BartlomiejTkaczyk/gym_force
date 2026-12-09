import 'package:health_force_mockup/features/training/domain/entities/week_plan.dart';
import 'package:health_force_mockup/features/training/domain/enums/week_training_status.dart';
import 'package:health_force_mockup/features/training/presentation/view_models/week_plan_view_model.dart';
import 'package:health_force_mockup/shared/clock/today_provider.dart';
import 'package:health_force_mockup/shared/day_areas/day_area.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'training_status_provider.g.dart';

/// The status of Trening on [date]: how the training of that day stands.
///
/// A training still ahead needs an action only today. A day without a
/// training needs nothing.
@riverpod
AsyncValue<DayAreaStatus> trainingStatus(Ref ref, DateTime date) {
  final today = ref.watch(todayProvider);
  final plan = ref.watch(weekPlanViewModelProvider(WeekPlan.startOf(date)));

  return AsyncData(switch (plan.trainingOn(date.weekday)?.status) {
    null => DayAreaStatus.none,
    WeekTrainingStatus.planned =>
      date.isAtSameMomentAs(today) ? DayAreaStatus.todo : DayAreaStatus.none,
    WeekTrainingStatus.active => DayAreaStatus.active,
    WeekTrainingStatus.done => DayAreaStatus.done,
    WeekTrainingStatus.missed => DayAreaStatus.missed,
  });
}
