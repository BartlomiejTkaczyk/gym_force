import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/sleep/domain/entities/night.dart';

/// The user's nights. A night belongs to the day the user woke up, or the
/// next one when they woke up from [Night.nextDayHour] on.
abstract interface class NightRepository {
  /// The nights still going on and those that ended at [since] or later, by
  /// when they were started, oldest first, now and after every change.
  Stream<List<Night>> watchRecent(DateTime since);

  /// The night that belongs to [date], if any; the one that ended last if
  /// there were more.
  Stream<Night?> watchEndedOn(DateTime date);

  /// Stores [night]: a new one, or a change to one stored before.
  Future<Result<void>> save(Night night);

  /// Removes the night with [id].
  Future<Result<void>> remove(String id);
}
