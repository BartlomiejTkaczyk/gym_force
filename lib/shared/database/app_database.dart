import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:health_force_mockup/shared/database/converters/calendar_date_converter.dart';
import 'package:health_force_mockup/shared/database/tables/food_tables.dart';
import 'package:health_force_mockup/shared/database/tables/plan_tables.dart';
import 'package:health_force_mockup/shared/database/tables/profile_tables.dart';
import 'package:health_force_mockup/shared/database/tables/sleep_tables.dart';
import 'package:health_force_mockup/shared/database/tables/training_tables.dart';
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

/// The app's local database.
@DriftDatabase(
  tables: [
    UserProfiles,
    SleepSettings,
    TrainingWeeks,
    TrainingDays,
    TrainingPlans,
    PlanExercises,
    ExercisePhotos,
    FoodSettings,
    Supplements,
    SupplementIntakes,
    WaterIntakes,
    Nights,
  ],
)
class AppDatabase extends _$AppDatabase {
  /// Opens the database file. Tests pass their own [executor].
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 11;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) => migrator.createAll(),
    onUpgrade: (migrator, from, to) async {
      // Version 1 had no tables.
      if (from < 2) await migrator.createTable(userProfiles);
      if (from < 3) await migrator.createTable(sleepSettings);
      if (from < 4) {
        await migrator.createTable(trainingWeeks);
        await migrator.createTable(trainingDays);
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
      if (from < 10) await migrator.createTable(nights);
      if (from < 11) {
        await migrator.addColumn(userProfiles, userProfiles.startDate);
      }
    },
    // SQLite ignores foreign keys unless asked to check them.
    beforeOpen: (details) => customStatement('PRAGMA foreign_keys = ON'),
  );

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
