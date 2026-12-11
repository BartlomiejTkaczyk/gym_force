import 'package:drift/drift.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/kpi/domain/entities/circumference_measurement.dart';
import 'package:health_force_mockup/features/kpi/domain/entities/weight_measurement.dart';
import 'package:health_force_mockup/features/kpi/domain/enums/body_part.dart';
import 'package:health_force_mockup/features/kpi/domain/repositories/body_measurement_repository.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';
import 'package:health_force_mockup/shared/database/drift_errors.dart';

/// Keeps the weigh-ins and the circumferences in the local database.
class DriftBodyMeasurementRepository implements BodyMeasurementRepository {
  const DriftBodyMeasurementRepository(this._database);

  final AppDatabase _database;

  @override
  Stream<List<WeightMeasurement>> watchWeights() {
    final weights = _database.weightMeasurements;
    return (_database.select(weights)
          ..orderBy([(row) => OrderingTerm.asc(row.measurementDate)]))
        .watch()
        .map(
          (rows) => [
            for (final row in rows)
              WeightMeasurement(
                date: row.measurementDate,
                grams: row.weightGrams,
              ),
          ],
        )
        .mapDriftErrors();
  }

  @override
  Stream<List<CircumferenceMeasurement>> watchCircumferences() {
    final circumferences = _database.circumferenceMeasurements;
    return (_database.select(circumferences)
          ..orderBy([(row) => OrderingTerm.asc(row.measurementDate)]))
        .watch()
        .map(
          (rows) => [
            for (final row in rows)
              // A part this version does not know is left out.
              if (BodyPart.values.asNameMap()[row.bodyPart] case final part?)
                CircumferenceMeasurement(
                  date: row.measurementDate,
                  part: part,
                  mm: row.lengthMm,
                ),
          ],
        )
        .mapDriftErrors();
  }

  @override
  Future<Result<void>> saveWeight(DateTime date, int grams) => runDrift(
    () => _database
        .into(_database.weightMeasurements)
        .insertOnConflictUpdate(
          WeightMeasurementsCompanion.insert(
            measurementDate: date,
            weightGrams: grams,
            updatedAt: Value(DateTime.now()),
          ),
        ),
  );

  @override
  Future<Result<void>> saveCircumferences(
    DateTime date,
    Map<BodyPart, int> lengthsMm,
  ) => runDrift(
    () => _database.batch((batch) {
      final now = DateTime.now();
      for (final MapEntry(key: part, value: mm) in lengthsMm.entries) {
        batch.insert(
          _database.circumferenceMeasurements,
          CircumferenceMeasurementsCompanion.insert(
            measurementDate: date,
            bodyPart: part.name,
            lengthMm: mm,
            updatedAt: Value(now),
          ),
          mode: InsertMode.insertOrReplace,
        );
      }
    }),
  );
}
