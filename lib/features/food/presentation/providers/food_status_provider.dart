import 'package:health_force_mockup/shared/day_areas/day_area.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'food_status_provider.g.dart';

/// The status of Jedzenie on [date].
///
/// The status rule does not exist yet, so every day has nothing to do.
@riverpod
Future<DayAreaStatus> foodStatus(Ref ref, DateTime date) async =>
    DayAreaStatus.none;
