import 'package:drift/drift.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/training/domain/entities/week_plan.dart';
import 'package:health_force_mockup/features/training/domain/repositories/week_plan_repository.dart';
import 'package:health_force_mockup/features/training/infrastructure/mappers/week_plan_row_mapper.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';
import 'package:health_force_mockup/shared/database/converters/calendar_date_converter.dart';
import 'package:health_force_mockup/shared/database/drift_errors.dart';

/// Reads the trainings of the weeks from the local database and keeps them
/// there: the plan of a week in the tables the training settings use, and
/// what became of the trainings in a table of its own.
class DriftWeekPlanRepository implements WeekPlanRepository {
  const DriftWeekPlanRepository(this._database);

  final AppDatabase _database;

  static const _date = CalendarDateConverter();

  @override
  Stream<WeekPlan> watchWeek(DateTime start) {
    final weeks = _database.trainingWeeks;
    final days = _database.trainingDays;
    final trainings = _database.trainings;
    final startDate = _date.toSql(start);

    // The latest week set on or before the one asked for.
    final followedStart = subqueryExpression<String>(
      _database.selectOnly(weeks)
        ..addColumns([weeks.weekStartDate.max()])
        ..where(weeks.weekStartDate.isSmallerOrEqualValue(startDate)),
    );
    // The date a training day falls on in the week asked for: the days
    // may be those of an earlier week.
    final dayDate = FunctionCallExpression<String>('date', [
      Variable.withString(startDate),
      const Constant('+') +
          (days.weekday - const Constant(DateTime.monday)).cast<String>() +
          const Constant(' days'),
    ]);
    final query =
        _database.select(weeks).join([
            leftOuterJoin(
              days,
              days.weekStartDate.equalsExp(weeks.weekStartDate),
            ),
            leftOuterJoin(trainings, trainings.trainingDate.equalsExp(dayDate)),
          ])
          ..where(weeks.weekStartDate.equalsExp(followedStart))
          ..orderBy([OrderingTerm.asc(days.weekday)]);

    return query.watch().map((rows) {
      if (rows.isEmpty) return WeekPlan.initial(start);
      return rows.first.readTable(weeks).toDomain([
        for (final row in rows)
          if (row.readTableOrNull(days) case final day?)
            (day, row.readTableOrNull(trainings)),
      ], start: start);
    }).mapDriftErrors();
  }

  @override
  Future<Result<void>> save(WeekPlan plan) => runDrift(
    () => _database.transaction(() async {
      final now = DateTime.now();
      final days = _database.trainingDays;
      final trainings = _database.trainings;

      await _database
          .into(_database.trainingWeeks)
          .insertOnConflictUpdate(plan.toWeekRow(updatedAt: now));
      await (_database.delete(
        days,
      )..where((day) => day.weekStartDate.equalsValue(plan.start))).go();
      await (_database.delete(trainings)..where(
            (training) => training.trainingDate.isBetweenValues(
              _date.toSql(plan.start),
              _date.toSql(plan.dateOf(DateTime.sunday)),
            ),
          ))
          .go();
      await _database.batch(
        (batch) => batch
          ..insertAll(days, plan.toDayRows(updatedAt: now))
          ..insertAll(trainings, plan.toTrainingRows(updatedAt: now)),
      );
    }),
  );
}
