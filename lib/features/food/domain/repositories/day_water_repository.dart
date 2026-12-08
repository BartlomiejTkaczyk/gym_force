import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/food/domain/entities/day_water.dart';

/// The water of a day: how much was drunk and the goal from the settings.
abstract interface class DayWaterRepository {
  /// The water of [date], now and after every change.
  Stream<DayWater> watchDay(DateTime date);

  /// Stores [ml] as the water drunk on [date].
  Future<Result<void>> setDrunk(DateTime date, int ml);
}
