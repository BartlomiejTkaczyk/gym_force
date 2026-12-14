import 'package:drift/drift.dart';
import 'package:gym_force/shared/database/app_database.dart';

/// Which tables are exchanged with the server, and the triggers that note
/// their changes in `sync_changes`.
///
/// The repositories do not take part: a trigger sees every write, also a
/// row deleted with the one it points at.
extension ChangeTracking on AppDatabase {
  /// The tables exchanged with the server, each before the tables that point
  /// at it.
  List<TableInfo<Table, Object?>> get syncedTables => [
    userProfiles,
    sleepSettings,
    foodSettings,
    kpiSettings,
    trainingPlans,
    planExercises,
    weeklyTrainingSchedules,
    scheduledTrainingDays,
    trainingLogs,
    trainingSetsLog,
    supplements,
    supplementIntakes,
    waterIntakes,
    nutritionIntakes,
    weightMeasurements,
    circumferenceMeasurements,
    nights,
  ];

  /// The tables with pictures, which stay on the device for now: a picture
  /// goes to file storage, not into a row on the server.
  List<TableInfo<Table, Object?>> get tablesNotSyncedYet => [
    exercisePhotos,
    progressPhotos,
  ];

  /// Makes the change triggers of every synced table anew. A table rebuilt
  /// by a migration loses its triggers, so this runs after each one.
  ///
  /// The triggers note nothing until the device is bound to an account, and
  /// nothing while rows taken from the server are being stored.
  Future<void> createChangeTriggers() async {
    for (final table in syncedTables) {
      final name = table.actualTableName;
      for (final (event, rows) in const [
        ('insert', ['NEW']),
        // Both keys, in case the change moved the row to another key.
        ('update', ['OLD', 'NEW']),
        ('delete', ['OLD']),
      ]) {
        await customStatement('DROP TRIGGER IF EXISTS sync_${name}_$event');
        await customStatement('''
          CREATE TRIGGER sync_${name}_$event
          AFTER ${event.toUpperCase()} ON "$name"
          WHEN EXISTS (SELECT 1 FROM sync_states WHERE applying_remote = 0)
          BEGIN
            ${[for (final row in rows) _noteChange(name, _keyOf(table, row))].join()}
          END''');
      }
    }
  }

  /// Queues every row of the synced tables for sending and forgets what was
  /// queued before, the deleted rows too.
  Future<void> queueAllRows() async {
    await customStatement('DELETE FROM sync_changes');
    for (final table in syncedTables) {
      final name = table.actualTableName;
      await customStatement('''
        INSERT INTO sync_changes (changed_table, row_key, changed_at)
        SELECT '$name', ${_keyOf(table, '"$name"')}, $_now FROM "$name"''');
    }
  }
}

/// The current time as `sync_changes.changed_at` holds it: the database
/// keeps a moment in time as whole seconds since 1970.
const _now = "CAST(strftime('%s', 'now') AS INTEGER)";

/// The primary key of a row of [table] as a JSON array; [row] is `NEW`,
/// `OLD` or the table's name.
String _keyOf(TableInfo<Table, Object?> table, String row) {
  final columns = [
    for (final column in table.$primaryKey) '$row."${column.$name}"',
  ];
  return 'json_array(${columns.join(', ')})';
}

/// The statements of a trigger that put the row with [key] in the queue,
/// in place of an entry it may already have.
///
/// Two statements, not `INSERT OR REPLACE`: inside a trigger that would
/// follow the conflict rule of the statement that fired it.
String _noteChange(String table, String key) =>
    '''
    DELETE FROM sync_changes WHERE changed_table = '$table' AND row_key = $key;
    INSERT INTO sync_changes (changed_table, row_key, changed_at)
    VALUES ('$table', $key, $_now);
    ''';
