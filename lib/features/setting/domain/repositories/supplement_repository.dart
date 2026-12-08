import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/setting/domain/entities/supplement.dart';

/// Access to the list of supplements.
abstract interface class SupplementRepository {
  /// The supplements in the order of the list, now and after every change.
  Stream<List<Supplement>> watchAll();

  /// Adds [supplement] at the end of the list.
  Future<Result<void>> create(Supplement supplement);

  /// Stores [supplement] in place of the one with its id. Its place on the
  /// list stays.
  Future<Result<void>> update(Supplement supplement);

  /// Removes the supplement with [id] from the list.
  Future<Result<void>> delete(String id);
}
