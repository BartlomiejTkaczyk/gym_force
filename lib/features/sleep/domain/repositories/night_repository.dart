import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/sleep/domain/entities/night.dart';

/// The user's nights. A night belongs to the day the user woke up.
abstract interface class NightRepository {
  /// The last [count] nights by when they were started, oldest first, now and
  /// after every change. The newest may still be going on.
  Stream<List<Night>> watchLatest(int count);

  /// The night that ended on [date], if any; the last one if there were
  /// more.
  Stream<Night?> watchEndedOn(DateTime date);

  /// Stores [night]: a new one, or a change to one stored before.
  Future<Result<void>> save(Night night);

  /// Removes the night with [id].
  Future<Result<void>> remove(String id);
}
