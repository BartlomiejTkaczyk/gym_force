import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/shared/database/app_database.dart';
import 'package:gym_force/shared/database/change_tracking.dart';
import 'package:sqlite3/sqlite3.dart' show sqlite3;

void main() {
  late AppDatabase database;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
  });

  /// Binds the device to an account, which turns the triggers on.
  Future<void> bind() => database
      .into(database.syncStates)
      .insert(SyncStatesCompanion.insert(accountId: 'account'));

  /// The queue as `table key` lines, oldest change first.
  Future<List<String>> queued() async {
    final rows = await (database.select(
      database.syncChanges,
    )..orderBy([(change) => OrderingTerm.asc(change.id)])).get();
    return [for (final row in rows) '${row.changedTable} ${row.rowKey}'];
  }

  Future<void> addWater(DateTime day, int ml) => database
      .into(database.waterIntakes)
      .insert(
        WaterIntakesCompanion.insert(intakeDate: day, drunkMl: ml),
        mode: InsertMode.insertOrReplace,
      );

  /// A plan with one exercise, a training and one set of it.
  Future<void> addTrainingWithSet() async {
    await database
        .into(database.trainingPlans)
        .insert(TrainingPlansCompanion.insert(id: 'A', focus: 'Nogi'));
    await database
        .into(database.planExercises)
        .insert(
          PlanExercisesCompanion.insert(
            id: 'exercise',
            planId: 'A',
            position: 0,
            name: 'Suwnica',
            sets: 3,
            reps: '10',
            howTo: '',
            restSeconds: 90,
          ),
        );
    await database
        .into(database.trainingLogs)
        .insert(
          TrainingLogsCompanion.insert(
            id: 'log',
            trainingDate: DateTime(2026, 12, 14),
            status: 'done',
          ),
        );
    await database
        .into(database.trainingSetsLog)
        .insert(
          TrainingSetsLogCompanion.insert(
            trainingLogId: 'log',
            exerciseId: 'exercise',
            position: 0,
            weightGrams: 80000,
            reps: 10,
            savedAt: DateTime(2026, 12, 14, 18),
          ),
        );
  }

  test('nothing is queued before the device is bound to an account', () async {
    await addWater(DateTime(2026, 12, 14), 500);

    expect(await queued(), isEmpty);
  });

  test('a row added, changed and deleted has one entry', () async {
    await bind();
    final day = DateTime(2026, 12, 14);

    await addWater(day, 250);
    expect(await queued(), ['water_intakes ["2026-12-14"]']);

    await database
        .update(database.waterIntakes)
        .write(const WaterIntakesCompanion(drunkMl: Value(500)));
    // Stored again in place of the row, as the repositories do.
    await addWater(day, 750);
    expect(await queued(), ['water_intakes ["2026-12-14"]']);

    await database.delete(database.waterIntakes).go();
    expect(await queued(), ['water_intakes ["2026-12-14"]']);
  });

  test('a row changed again gets a new entry', () async {
    await bind();
    await addWater(DateTime(2026, 12, 14), 250);
    final first = await database.select(database.syncChanges).getSingle();

    await addWater(DateTime(2026, 12, 14), 500);
    final second = await database.select(database.syncChanges).getSingle();

    expect(second.id, greaterThan(first.id));
  });

  test('the key holds every key column, in order', () async {
    await bind();

    await database
        .into(database.circumferenceMeasurements)
        .insert(
          CircumferenceMeasurementsCompanion.insert(
            measurementDate: DateTime(2026, 12, 14),
            bodyPart: 'waist',
            lengthMm: 874,
          ),
        );
    await database
        .into(database.sleepSettings)
        .insert(
          SleepSettingsCompanion.insert(
            goalMinutes: 480,
            fallAsleepMinutes: 15,
          ),
        );

    expect(await queued(), [
      'circumference_measurements ["2026-12-14","waist"]',
      'sleep_settings [1]',
    ]);
  });

  test('rows deleted with the row they point at are queued too', () async {
    await addTrainingWithSet();
    await bind();

    // Takes the exercise along, and with it the set.
    await database.delete(database.trainingPlans).go();

    expect(await queued(), [
      'training_sets_log ["log","exercise",0]',
      'plan_exercises ["exercise"]',
      'training_plans ["A"]',
    ]);
  });

  test('a row moved to another key queues both keys', () async {
    await bind();
    await addWater(DateTime(2026, 12, 14), 500);

    await database
        .update(database.waterIntakes)
        .write(
          WaterIntakesCompanion(intakeDate: Value(DateTime(2026, 12, 15))),
        );

    expect(await queued(), [
      'water_intakes ["2026-12-14"]',
      'water_intakes ["2026-12-15"]',
    ]);
  });

  test('nothing is queued while rows from the server are stored', () async {
    await bind();
    await database
        .update(database.syncStates)
        .write(const SyncStatesCompanion(applyingRemote: Value(true)));

    await addWater(DateTime(2026, 12, 14), 500);

    expect(await queued(), isEmpty);
  });

  test('pictures are not queued', () async {
    await bind();

    await database
        .into(database.progressPhotos)
        .insert(
          ProgressPhotosCompanion.insert(
            id: 'photo',
            photoDate: DateTime(2026, 12, 14),
            position: 0,
            image: Uint8List(1),
          ),
        );

    expect(await queued(), isEmpty);
  });

  test('queueAllRows queues each row once and forgets the rest', () async {
    await addTrainingWithSet();
    await bind();
    await addWater(DateTime(2026, 12, 14), 500);
    await database.delete(database.waterIntakes).go();

    await database.queueAllRows();

    expect(await queued(), [
      'training_plans ["A"]',
      'plan_exercises ["exercise"]',
      'training_logs ["log"]',
      'training_sets_log ["log","exercise",0]',
    ]);
  });

  test('every table is synced, waits for it, or serves it', () {
    final decided = {
      ...database.syncedTables,
      ...database.tablesNotSyncedYet,
      database.syncStates,
      database.syncChanges,
    };

    expect(
      database.allTables.where((table) => !decided.contains(table)),
      isEmpty,
      reason: 'A new table goes to syncedTables or tablesNotSyncedYet.',
    );
    expect(database.syncedTables.toSet(), hasLength(17));
  });

  test('a synced table comes after the tables it points at', () async {
    final names = [
      for (final table in database.syncedTables) table.actualTableName,
    ];

    for (final (index, name) in names.indexed) {
      final links = await database
          .customSelect('PRAGMA foreign_key_list("$name")')
          .get();
      for (final link in links) {
        final target = link.read<String>('table');
        expect(
          names.sublist(0, index),
          contains(target),
          reason: '$name points at $target',
        );
      }
    }
  });

  test('an upgrade from version 17 adds the queue and the triggers', () async {
    // This test opens its own databases, one at a time.
    await database.close();
    final file = sqlite3.openInMemory();
    addTearDown(file.close);
    AppDatabase open() =>
        AppDatabase(NativeDatabase.opened(file, closeUnderlyingOnClose: false));

    // The newest schema taken back to what version 17 had of it.
    final created = open();
    await created.customSelect('SELECT 1').get();
    await created.close();
    final triggers = file.select(
      "SELECT name FROM sqlite_master WHERE type = 'trigger'",
    );
    expect(triggers, hasLength(17 * 3));
    for (final trigger in triggers) {
      file.execute('DROP TRIGGER "${trigger['name']}"');
    }
    file
      ..execute('DROP TABLE sync_changes')
      ..execute('DROP TABLE sync_states')
      ..execute(
        "INSERT INTO water_intakes (intake_date, drunk_ml, updated_at) "
        "VALUES ('2026-12-14', 500, 0)",
      )
      ..execute('PRAGMA user_version = 17');

    final upgraded = open();
    addTearDown(upgraded.close);
    await upgraded
        .into(upgraded.syncStates)
        .insert(SyncStatesCompanion.insert(accountId: 'account'));
    await upgraded.delete(upgraded.waterIntakes).go();

    final changes = await upgraded.select(upgraded.syncChanges).get();
    expect(changes.single.rowKey, '["2026-12-14"]');
  });
}
