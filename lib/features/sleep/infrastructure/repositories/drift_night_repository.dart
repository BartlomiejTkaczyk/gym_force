import 'package:drift/drift.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/sleep/domain/entities/night.dart';
import 'package:health_force_mockup/features/sleep/domain/repositories/night_repository.dart';
import 'package:health_force_mockup/features/sleep/infrastructure/mappers/night_row_mapper.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';
import 'package:health_force_mockup/shared/database/drift_errors.dart';

/// Keeps the user's nights in the local database.
class DriftNightRepository implements NightRepository {
  const DriftNightRepository(this._database);

  final AppDatabase _database;

  $NightsTable get _nights => _database.nights;

  @override
  Stream<List<Night>> watchLatest(int count) =>
      (_database.select(_nights)
            ..orderBy([(night) => OrderingTerm.desc(night.markedAt)])
            ..limit(count))
          .watch()
          .map((rows) => [for (final row in rows.reversed) row.toDomain()])
          .mapDriftErrors();

  @override
  Stream<Night?> watchEndedOn(DateTime date) {
    final dayStart = DateTime(date.year, date.month, date.day);
    final nextDayStart = DateTime(date.year, date.month, date.day + 1);
    return (_database.select(_nights)
          ..where(
            (night) =>
                night.wokeAt.isBiggerOrEqualValue(dayStart) &
                night.wokeAt.isSmallerThanValue(nextDayStart),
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
