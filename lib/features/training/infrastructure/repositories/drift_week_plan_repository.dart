import 'package:drift/drift.dart';
import 'package:health_force_mockup/core/errors/app_error.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/training/domain/entities/week_plan.dart';
import 'package:health_force_mockup/features/training/domain/repositories/week_plan_repository.dart';
import 'package:health_force_mockup/features/training/infrastructure/mappers/week_plan_row_mapper.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';
import 'package:health_force_mockup/shared/database/converters/calendar_date_converter.dart';
import 'package:health_force_mockup/shared/database/drift_errors.dart';

/// Reads the trainings of the weeks from the local database and keeps them
/// there: the plan of a week in the tables the training settings use, and
/// what became of the trainings in their logs.
class DriftWeekPlanRepository implements WeekPlanRepository {
  const DriftWeekPlanRepository(this._database);

  final AppDatabase _database;

  static const _date = CalendarDateConverter();

  @override
  Stream<WeekPlan> watchWeek(DateTime start) {
    final weeks = _database.weeklyTrainingSchedules;
    final days = _database.scheduledTrainingDays;
    final logs = _database.trainingLogs;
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
            leftOuterJoin(logs, logs.trainingDate.equalsExp(dayDate)),
          ])
          ..where(weeks.weekStartDate.equalsExp(followedStart))
          ..orderBy([OrderingTerm.asc(days.weekday)]);

    return query.watch().asyncMap((rows) async {
      if (rows.isNotEmpty) {
        return rows.first.readTable(weeks).toDomain([
          for (final row in rows)
            if (row.readTableOrNull(days) case final day?)
              (day, row.readTableOrNull(logs)),
        ], start: start);
      }
      // No week set yet: the initial days, with what became of them.
      final initial = WeekPlan.initial(start);
      final stored =
          await (_database.select(logs)..where(
                (log) => log.trainingDate.isBetweenValues(
                  startDate,
                  _date.toSql(initial.dateOf(DateTime.sunday)),
                ),
              ))
              .get();
      return initial.withLogRows(stored);
    }).mapDriftErrors();
  }

  /// Writes only what changed: the days of the week when they did, and the
  /// logs of the trainings changed, by id. A log is deleted, with its sets,
  /// only when this change takes its training back to the plan; one the
  /// [previous] plan did not know of stays, and a change that would give
  /// its day a second log is not stored at all.
  @override
  Future<Result<void>> save(WeekPlan plan, {required WeekPlan previous}) =>
      runDrift(
        () => _database.transaction(() async {
          final now = DateTime.now();
          final days = _database.scheduledTrainingDays;
          final logs = _database.trainingLogs;

          if (plan.hasOtherScheduleThan(previous)) {
            await _database
                .into(_database.weeklyTrainingSchedules)
                .insertOnConflictUpdate(plan.toScheduleRow(updatedAt: now));
            await (_database.delete(
              days,
            )..where((day) => day.weekStartDate.equalsValue(plan.start))).go();
            await _database.batch(
              (batch) => batch.insertAll(days, plan.toDayRows(updatedAt: now)),
            );
          }

          final gone = plan.logIdsGoneSince(previous);
          if (gone.isNotEmpty) {
            await (_database.delete(
              logs,
            )..where((log) => log.id.isIn(gone))).go();
          }
          final changed = plan.toLogRowsChangedSince(previous, updatedAt: now);
          if (changed.isEmpty) return;
          await _database.batch(
            (batch) => batch.insertAllOnConflictUpdate(logs, changed),
          );

          // A day holds one training. A second log on a day means the
          // plan was read before that day changed; nothing is stored then.
          final logCount = logs.id.count();
          final doubled =
              await (_database.selectOnly(logs)
                    ..addColumns([logs.trainingDate])
                    ..where(
                      logs.trainingDate.isBetweenValues(
                        _date.toSql(plan.start),
                        _date.toSql(plan.dateOf(DateTime.sunday)),
                      ),
                    )
                    ..groupBy([
                      logs.trainingDate,
                    ], having: logCount.isBiggerThanValue(1))
                    ..limit(1))
                  .get();
          if (doubled.isNotEmpty) throw const ConflictError();
        }),
      );
}
