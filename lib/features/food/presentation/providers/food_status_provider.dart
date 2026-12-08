import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:health_force_mockup/features/food/domain/entities/food_day.dart';
import 'package:health_force_mockup/features/food/domain/enums/food_day_status.dart';
import 'package:health_force_mockup/features/food/presentation/view_models/day_nutrition_view_model.dart';
import 'package:health_force_mockup/features/food/presentation/view_models/day_supplements_view_model.dart';
import 'package:health_force_mockup/features/food/presentation/view_models/day_water_view_model.dart';
import 'package:health_force_mockup/shared/clock/today_provider.dart';
import 'package:health_force_mockup/shared/day_areas/day_area.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'food_status_provider.g.dart';

/// The status of Jedzenie on [date], by the rule in `FoodDay.statusAt`.
///
/// It follows every change in the Tiles. Today it is also checked again
/// when the next supplement's reminder time comes, and when the app comes
/// back to the screen; a new day turns today into a past day.
@riverpod
AsyncValue<DayAreaStatus> foodStatus(Ref ref, DateTime date) {
  ref.watch(todayProvider);
  final supplements = ref.watch(daySupplementsViewModelProvider(date));
  final water = ref.watch(dayWaterViewModelProvider(date));
  final nutrition = ref.watch(dayNutritionViewModelProvider(date));

  for (final part in [supplements, water, nutrition]) {
    if (part case AsyncError(:final error, :final stackTrace)) {
      return AsyncError(error, stackTrace);
    }
  }
  final supplementList = supplements.value;
  final dayWater = water.value;
  final dayNutrition = nutrition.value;
  if (supplementList == null || dayWater == null || dayNutrition == null) {
    return const AsyncLoading();
  }

  final day = FoodDay(
    date: date,
    supplements: supplementList,
    water: dayWater,
    nutrition: dayNutrition,
  );
  final now = DateTime.now();
  final status = day.statusAt(now);

  final next = day.nextDueAfter(now);
  if (next != null) {
    // A second late, so the reminder minute has surely begun.
    final timer = Timer(
      next.difference(now) + const Duration(seconds: 1),
      ref.invalidateSelf,
    );
    // Timers do not run while the app is in the background.
    final lifecycle = AppLifecycleListener(onResume: ref.invalidateSelf);
    ref.onDispose(() {
      timer.cancel();
      lifecycle.dispose();
    });
  }

  return AsyncData(switch (status) {
    FoodDayStatus.nothingToDo => DayAreaStatus.none,
    FoodDayStatus.supplementDue => DayAreaStatus.todo,
    FoodDayStatus.done => DayAreaStatus.done,
    FoodDayStatus.missed => DayAreaStatus.missed,
  });
}
