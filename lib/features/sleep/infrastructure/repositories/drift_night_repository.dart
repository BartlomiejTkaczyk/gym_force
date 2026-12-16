import 'package:drift/drift.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/sleep/domain/entities/night.dart';
import 'package:gym_force/features/sleep/domain/repositories/night_repository.dart';
import 'package:gym_force/features/sleep/infrastructure/mappers/night_row_mapper.dart';
import 'package:gym_force/shared/database/app_database.dart';
import 'package:gym_force/shared/database/drift_errors.dart';

/// Keeps the user's nights in the local database.
class DriftNightRepository implements NightRepository {
  const DriftNightRepository(this._database);

  final AppDatabase _database;

  $NightsTable get _nights => _database.nights;

  @override
  Stream<List<Night>> watchRecent(DateTime since) =>
      (_database.select(_nights)
            ..where(
              (night) =>
                  night.wokeAt.isNull() | night.wokeAt.isBiggerOrEqualValue(since),
            )
            ..orderBy([(night) => OrderingTerm.asc(night.markedAt)]))
          .watch()
          .map((rows) => [for (final row in rows) row.toDomain()])
          .mapDriftErrors();

  @override
  Stream<Night?> watchEndedOn(DateTime date) {
    // The day's nights end from the day before at Night.nextDayHour.
    final from = DateTime(date.year, date.month, date.day - 1, Night.nextDayHour);
    final until = DateTime(date.year, date.month, date.day, Night.nextDayHour);
    return (_database.select(_nights)
          ..where(
            (night) =>
                night.wokeAt.isBiggerOrEqualValue(from) &
                night.wokeAt.isSmallerThanValue(until),
          )
          ..orderBy([(night) => OrderingTerm.desc(night.wokeAt)])
          ..limit(1))
        .watchSingleOrNull()
        .map((row) => row?.toDomain())
        .mapDriftErrors();
  }

  @override
  Future<Result<void>> save(Night night) => runDrift(
    () => _database
        .into(_nights)
        .insertOnConflictUpdate(night.toRow(updatedAt: DateTime.now())),
  );

  @override
  Future<Result<void>> remove(String id) => runDrift(
    () => (_database.delete(_nights)..where((night) => night.id.equals(id))).go(),
  );
}
