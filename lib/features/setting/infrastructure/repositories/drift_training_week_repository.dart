import 'package:drift/drift.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/setting/domain/entities/training_week.dart';
import 'package:health_force_mockup/features/setting/domain/repositories/training_week_repository.dart';
import 'package:health_force_mockup/features/setting/infrastructure/mappers/training_week_row_mapper.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';
import 'package:health_force_mockup/shared/database/converters/calendar_date_converter.dart';
import 'package:health_force_mockup/shared/database/drift_errors.dart';

/// Keeps the training plans of the weeks in the local database.
class DriftTrainingWeekRepository implements TrainingWeekRepository {
  const DriftTrainingWeekRepository(this._database);

  final AppDatabase _database;

  @override
  Stream<TrainingWeek> watch(DateTime start) {
    final weeks = _database.weeklyTrainingSchedules;
    final days = _database.scheduledTrainingDays;

    // The latest week set on or before the one asked for.
    final followedStart = subqueryExpression<String>(
      _database.selectOnly(weeks)
        ..addColumns([weeks.weekStartDate.max()])
        ..where(
          weeks.weekStartDate.isSmallerOrEqualValue(
            const CalendarDateConverter().toSql(start),
          ),
        ),
    );
    final query =
        _database.select(weeks).join([
            leftOuterJoin(
              days,
              days.weekStartDate.equalsExp(weeks.weekStartDate),
            ),
          ])
          ..where(weeks.weekStartDate.equalsExp(followedStart))
          ..orderBy([OrderingTerm.asc(days.weekday)]);

    return query.watch().map((rows) {
      if (rows.isEmpty) return TrainingWeek.initial(start);
      return rows.first.readTable(weeks).toDomain([
        for (final row in rows) ?row.readTableOrNull(days),
      ], start: start);
    }).mapDriftErrors();
  }

  @override
  Future<Result<void>> save(TrainingWeek week) => runDrift(
    () => _database.transaction(() async {
      final now = DateTime.now();
      final days = _database.scheduledTrainingDays;
      await _database
          .into(_database.weeklyTrainingSchedules)
          .insertOnConflictUpdate(week.toRow(updatedAt: now));
      await (_database.delete(
        days,
      )..where((day) => day.weekStartDate.equalsValue(week.start))).go();
      await _database.batch(
        (batch) => batch.insertAll(days, week.toDayRows(updatedAt: now)),
      );
    }),
  );
}
