import 'package:health_force_mockup/dev/sample_day_areas.dart';
import 'package:health_force_mockup/features/sleep/sleep_day_area.dart';
import 'package:health_force_mockup/shared/day_areas/day_area.dart';

/// Areas shown on Home, in Pebble order: one entry per Area feature.
///
/// Sample Areas stand in for the Area features that do not exist yet.
final List<DayArea> appDayAreas = [sleepDayArea, ...sampleDayAreas];
