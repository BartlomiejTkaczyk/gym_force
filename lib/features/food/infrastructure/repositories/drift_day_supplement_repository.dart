import 'package:drift/drift.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/food/domain/entities/day_supplement.dart';
import 'package:health_force_mockup/features/food/domain/repositories/day_supplement_repository.dart';
import 'package:health_force_mockup/features/food/infrastructure/mappers/day_supplement_row_mapper.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';
import 'package:health_force_mockup/shared/database/converters/calendar_date_converter.dart';
import 'package:health_force_mockup/shared/database/drift_errors.dart';

/// Reads the supplements and keeps which were taken in the local database.
class DriftDaySupplementRepository implements DaySupplementRepository {
  const DriftDaySupplementRepository(this._database);

  final AppDatabase _database;

  @override
  Stream<List<DaySupplement>> watchDay(DateTime date) {
    final supplements = _database.supplements;
    final intakes = _database.supplementIntakes;
    final day = const CalendarDateConverter().toSql(date);

    final query =
        _database.select(supplements).join([
            leftOuterJoin(
              intakes,
              intakes.supplementId.equalsExp(supplements.id) &
                  intakes.takenDate.equals(day),
              useColumns: false,
            ),
          ])
          ..addColumns([intakes.supplementId])
          ..orderBy([OrderingTerm.asc(supplements.position)]);

    return query
        .watch()
        .map(
          (rows) => [
            for (final row in rows)
              row
                  .readTable(supplements)
                  .toDaySupplement(
                    taken: row.read(intakes.supplementId) != null,
                  ),
          ],
        )
        .mapDriftErrors();
  }

  @override
  Future<Result<void>> setTaken(
    String supplementId,
    DateTime date, {
    required bool taken,
  }) {
    final intakes = _database.supplementIntakes;
    return runDrift(() async {
      if (taken) {
        await _database
            .into(intakes)
            .insert(
              SupplementIntakesCompanion.insert(
                supplementId: supplementId,
                takenDate: date,
                updatedAt: Value(DateTime.now()),
              ),
              mode: InsertMode.insertOrReplace,
            );
      } else {
        await (_database.delete(intakes)..where(
              (row) =>
                  row.supplementId.equals(supplementId) &
                  row.takenDate.equalsValue(date),
            ))
            .go();
      }
    });
  }
}
