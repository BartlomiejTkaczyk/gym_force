import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/food/domain/entities/day_supplement.dart';

/// The supplements of a day and which of them were taken.
abstract interface class DaySupplementRepository {
  /// The supplements in the order of the list, each marked taken or not on
  /// [date], now and after every change.
  Stream<List<DaySupplement>> watchDay(DateTime date);

  /// Marks the supplement with [supplementId] as taken on [date], or not.
  Future<Result<void>> setTaken(
    String supplementId,
    DateTime date, {
    required bool taken,
  });
}
