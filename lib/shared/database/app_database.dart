import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:gym_force/shared/database/change_tracking.dart';
import 'package:gym_force/shared/database/converters/calendar_date_converter.dart';
import 'package:gym_force/shared/database/tables/food_tables.dart';
import 'package:gym_force/shared/database/tables/kpi_tables.dart';
import 'package:gym_force/shared/database/tables/plan_tables.dart';
import 'package:gym_force/shared/database/tables/profile_tables.dart';
import 'package:gym_force/shared/database/tables/sleep_tables.dart';
import 'package:gym_force/shared/database/tables/sync_tables.dart';
import 'package:gym_force/shared/database/tables/training_tables.dart';
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

/// The app's local database.
@DriftDatabase(
  tables: [
    UserProfiles,
    SleepSettings,
    WeeklyTrainingSchedules,
    ScheduledTrainingDays,
    TrainingLogs,
    TrainingSetsLog,
    TrainingPlans,
    PlanExercises,
    ExercisePhotos,
    FoodSettings,
    Supplements,
    SupplementIntakes,
    WaterIntakes,
    NutritionIntakes,
    KpiSettings,
    WeightMeasurements,
    CircumferenceMeasurements,
    ProgressPhotos,
    Nights,
    SyncStates,
    SyncChanges,
  ],
)
class AppDatabase extends _$AppDatabase {
  /// Opens the database file. Tests pass their own [executor].
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 18;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) => migrator.createAll(),
    onUpgrade: (migrator, from, to) async {
      // Version 1 had no tables.
      if (from < 2) await migrator.createTable(userProfiles);
      if (from < 3) await migrator.createTable(sleepSettings);
      // Named training_weeks and training_days before version 13.
      if (from < 4) {
        await migrator.createTable(weeklyTrainingSchedules);
        await migrator.createTable(scheduledTrainingDays);
      }
      if (from < 5) {
        await migrator.createTable(trainingPlans);
        await migrator.createTable(planExercises);
      }
      if (from < 6) await migrator.createTable(exercisePhotos);
      if (from < 7) {
        await migrator.createTable(foodSettings);
        await migrator.createTable(supplements);
      }
      if (from < 8) await migrator.createTable(supplementIntakes);
      if (from < 9) await migrator.createTable(waterIntakes);
      if (from < 10) await migrator.createTable(nutritionIntakes);
      if (from < 13) {
        if (from >= 4) {
          await migrator.renameTable(weeklyTrainingSchedules, 'training_weeks');
          await migrator.renameTable(scheduledTrainingDays, 'training_days');
        }
        await migrator.createTable(trainingLogs);
        await migrator.createTable(trainingSetsLog);
        if (from >= 11) await _moveTrainingsToLogs(from);
      }
      if (from < 14) {
        await migrator.createTable(kpiSettings);
        await migrator.createTable(weightMeasurements);
        await migrator.createTable(circumferenceMeasurements);
        await migrator.createTable(progressPhotos);
      }
      if (from < 15) await migrator.createTable(nights);
      // A profile table made above already has the column.
      if (from >= 2 && from < 16) {
        await migrator.addColumn(userProfiles, userProfiles.startDate);
      }
      // Training logs made above already have the column.
      if (from >= 13 && from < 17) {
        await migrator.addColumn(trainingLogs, trainingLogs.isExtra);
      }
      if (from < 18) {
        await migrator.createTable(syncStates);
        await migrator.createTable(syncChanges);
      }
    },
    beforeOpen: (details) async {
      // SQLite ignores foreign keys unless asked to check them.
      await customStatement('PRAGMA foreign_keys = ON');
      // Not part of the schema Drift creates, and lost by a table that a
      // migration rebuilds.
      if (details.wasCreated || details.hadUpgrade) {
        await createChangeTriggers();
      }
      // The server may hold values of columns a newer schema has just
      // added: the next exchange takes every row again, with them.
      if (details.hadUpgrade) {
        await update(syncStates)
            .write(const SyncStatesCompanion(pulledSeq: Value(0)));
      }
    },
  );

  /// Moves the trainings kept by version 11 in `trainings`, and by version
  /// 12 also in `training_sessions` and `session_sets`, to the training
  /// logs. A training with a session takes the session's id, so its sets
  /// still point at it; one without gets a new UUID. Sets of a session no
  /// training points at are left behind.
  Future<void> _moveTrainingsToLogs(int from) async {
    if (from == 11) {
      await customStatement('''
        INSERT INTO training_logs
          (id, training_date, status, started_at, finished_at, updated_at)
        SELECT $_newUuid, training_date, status, started_at, finished_at,
          updated_at
        FROM trainings''');
      await customStatement('DROP TABLE trainings');
      return;
    }

    await customStatement('''
      INSERT INTO training_logs
        (id, training_date, status, started_at, finished_at, plan_id,
          open_exercise_id, updated_at)
      SELECT COALESCE(t.session_id, $_newUuid), t.training_date, t.status,
        t.started_at, t.finished_at, s.plan_id, s.open_exercise_id,
        t.updated_at
      FROM trainings t LEFT JOIN training_sessions s ON s.id = t.session_id''');
    await customStatement('''
      INSERT INTO training_sets_log
        (training_log_id, exercise_id, position, weight_grams, reps, rating,
          saved_at, rest_ends_at, updated_at)
      SELECT session_id, exercise_id, position, weight_grams, reps, rating,
        saved_at, rest_ends_at, updated_at
      FROM session_sets
      WHERE session_id IN (SELECT id FROM training_logs)''');
    await customStatement('DROP TABLE session_sets');
    await customStatement('DROP TABLE trainings');
    await customStatement('DROP TABLE training_sessions');
  }

  /// A new random UUID (version 4) for each row, in SQL.
  static const _newUuid =
      "lower(hex(randomblob(4)) || '-' || hex(randomblob(2)) || '-4' || "
      "substr(hex(randomblob(2)), 2) || '-' || "
      "substr('89ab', (random() & 3) + 1, 1) || "
      "substr(hex(randomblob(2)), 2) || '-' || hex(randomblob(6)))";

  static QueryExecutor _openConnection() => driftDatabase(
    name: 'health_force',
    native: const DriftNativeOptions(
      databaseDirectory: getApplicationSupportDirectory,
    ),
    // Both files live in web/ and come from the drift release matching the
    // drift version in pubspec.lock.
    web: DriftWebOptions(
      sqlite3Wasm: Uri.parse('sqlite3.wasm'),
      driftWorker: Uri.parse('drift_worker.js'),
    ),
  );
}
