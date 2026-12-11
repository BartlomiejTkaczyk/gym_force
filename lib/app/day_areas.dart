import 'package:go_router/go_router.dart';
import 'package:health_force_mockup/app/routing/routes.dart';
import 'package:health_force_mockup/features/food/food_day_area.dart';
import 'package:health_force_mockup/features/kpi/kpi_day_area.dart';
import 'package:health_force_mockup/features/sleep/sleep_day_area.dart';
import 'package:health_force_mockup/features/training/training_day_area.dart';
import 'package:health_force_mockup/shared/day_areas/day_area.dart';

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
