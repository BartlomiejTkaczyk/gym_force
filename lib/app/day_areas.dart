import 'package:go_router/go_router.dart';
import 'package:gym_force/app/routing/routes.dart';
import 'package:gym_force/features/food/food_day_area.dart';
import 'package:gym_force/features/kpi/kpi_day_area.dart';
import 'package:gym_force/features/sleep/sleep_day_area.dart';
import 'package:gym_force/features/training/training_day_area.dart';
import 'package:gym_force/shared/day_areas/day_area.dart';

/// Areas shown on Home, in Pebble order: one entry per Area feature.
final List<DayArea> appDayAreas = [
  sleepDayArea,
  foodDayArea,
  trainingDayArea(
    onSessionOpened: (context, date) =>
        context.push(Routes.trainingSession(date)),
  ),
  kpiDayArea(onOverviewOpened: (context) => context.push(Routes.kpiOverview)),
];
