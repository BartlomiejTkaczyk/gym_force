import 'package:drift/drift.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/setting/domain/entities/supplement.dart';
import 'package:health_force_mockup/features/setting/domain/repositories/supplement_repository.dart';
import 'package:health_force_mockup/features/setting/infrastructure/mappers/supplement_row_mapper.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';
import 'package:health_force_mockup/shared/database/drift_errors.dart';

/// Keeps the supplements in the local database.
class DriftSupplementRepository implements SupplementRepository {
  const DriftSupplementRepository(this._database);

  final AppDatabase _database;

  @override
  Stream<List<Supplement>> watchAll() =>
      (_database.select(_database.supplements)
            ..orderBy([(row) => OrderingTerm.asc(row.position)]))
          .watch()
          .map((rows) => [for (final row in rows) row.toDomain()])
          .mapDriftErrors();

  @override
  Future<Result<void>> create(Supplement supplement) => runDrift(
    () => _database.transaction(() async {
      final lastPosition = _database.supplements.position.max();
      final last =
          await (_database.selectOnly(_database.supplements)
                ..addColumns([lastPosition]))
              .map((row) => row.read(lastPosition))
              .getSingle();

      await _database
          .into(_database.supplements)
          .insert(
            supplement.toRow(
              position: (last ?? -1) + 1,
              updatedAt: DateTime.now(),
            ),
          );
    }),
  );

  @override
  Future<Result<void>> update(Supplement supplement) => runDrift(
    () =>
        (_database.update(_database.supplements)
              ..where((row) => row.id.equals(supplement.id)))
            .write(supplement.toChanges(updatedAt: DateTime.now())),
  );

  @override
  Future<Result<void>> delete(String id) => runDrift(
    () => (_database.delete(
      _database.supplements,
    )..where((row) => row.id.equals(id))).go(),
  );
}
