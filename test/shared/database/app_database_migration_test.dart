import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/shared/database/app_database.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  late Database sqlite;

  setUp(() => sqlite = sqlite3.openInMemory());
  tearDown(() => sqlite.close());

  /// The app's database on [sqlite], which stays open when it is closed.
  AppDatabase open() =>
      AppDatabase(NativeDatabase.opened(sqlite, closeUnderlyingOnClose: false));

  int userVersion() =>
      sqlite.select('PRAGMA user_version').single.values.single! as int;

  /// Makes [sqlite] a database of version 16: the tables of today without
  /// what versions 17 and 18 added.
  Future<void> makeVersion16() async {
    final database = open();
    // The first query creates the tables.
    await database.customSelect('SELECT 1').get();
    await database.close();
    // Version 18: the synchronisation's triggers and tables.
    final triggers = sqlite.select(
      "SELECT name FROM sqlite_master WHERE type = 'trigger'",
    );
    for (final trigger in triggers) {
      sqlite.execute('DROP TRIGGER "${trigger['name']}"');
    }
    sqlite
      ..execute('DROP TABLE sync_changes')
      ..execute('DROP TABLE sync_states')
      // Version 17.
      ..execute('ALTER TABLE training_logs DROP COLUMN is_extra')
      ..execute('PRAGMA user_version = 16');
  }

  test('a new database is of version 18', () async {
    final database = open();
    await database.customSelect('SELECT 1').get();
    await database.close();

    expect(userVersion(), 18);
  });

  test('a training log is not extra unless stored so', () async {
    final database = open();
    addTearDown(database.close);
    final logs = database.trainingLogs;

    await database.batch(
      (batch) => batch.insertAll(logs, [
        TrainingLogsCompanion.insert(
          id: 'ordinary',
          trainingDate: DateTime(2026, 12, 14),
          status: 'done',
        ),
        TrainingLogsCompanion.insert(
          id: 'extra',
          trainingDate: DateTime(2026, 12, 17),
          status: 'done',
          isExtra: const Value(true),
        ),
      ]),
    );

    final stored = await database.select(logs).get();
    expect(
      {for (final log in stored) log.id: log.isExtra},
      {'ordinary': false, 'extra': true},
    );
  });

  test('version 16 keeps its trainings, as ordinary ones', () async {
    await makeVersion16();
    sqlite.execute('''
      INSERT INTO training_logs
        (id, training_date, status, started_at, finished_at, plan_id,
          updated_at)
      VALUES ('log', '2026-12-14', 'done', 1765735200, 1765739100, 'A',
        1765739100)''');

    final database = open();
    addTearDown(database.close);
    final stored = await database.select(database.trainingLogs).get();

    expect(userVersion(), 18);
    expect(stored, hasLength(1));
    final log = stored.single;
    expect(log.id, 'log');
    expect(log.trainingDate, DateTime(2026, 12, 14));
    expect(log.status, 'done');
    expect(log.planId, 'A');
    expect(log.isExtra, isFalse);
  });

  test('an upgrade makes the next exchange take every row again', () async {
    final database = open();
    await database
        .into(database.syncStates)
        .insert(
          SyncStatesCompanion.insert(
            accountId: 'account',
            pulledSeq: const Value(7),
          ),
        );
    await database.close();

    // Opened again at the same version, it goes on from where it was.
    final same = open();
    expect((await same.select(same.syncStates).getSingle()).pulledSeq, 7);
    await same.close();

    final upgraded = _NextVersion(
      NativeDatabase.opened(sqlite, closeUnderlyingOnClose: false),
    );
    addTearDown(upgraded.close);
    final state = await upgraded.select(upgraded.syncStates).getSingle();
    expect(state.pulledSeq, 0);
    expect(state.accountId, 'account');
  });
}

/// The app's database as the next version of the app opens it: a schema
/// one version later, with nothing to change in the tables.
class _NextVersion extends AppDatabase {
  _NextVersion(QueryExecutor super.executor);

  @override
  int get schemaVersion => super.schemaVersion + 1;
}
