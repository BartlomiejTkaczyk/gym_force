import 'dart:convert';
import 'dart:math' as math;

import 'package:drift/drift.dart';
import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/shared/database/app_database.dart';
import 'package:gym_force/shared/database/change_tracking.dart';
import 'package:gym_force/shared/database/drift_error_mapper.dart';
import 'package:gym_force/shared/logging/app_log.dart';
import 'package:gym_force/shared/sync/domain/ports/sync_remote.dart';
import 'package:gym_force/shared/sync/infrastructure/mappers/sync_row_mapper.dart';

/// A row changed on this device and waiting to be sent.
typedef LocalChange = ({int id, List<Object?> key, DateTime changedAt});

/// The local side of synchronisation: the queue of rows changed here, and
/// the storing of rows taken from the server.
///
/// It reads and writes any synced table by its SQL name, so a new table
/// needs no code here. Its calls throw what the database throws.
class DriftSyncStore {
  DriftSyncStore(this._database)
    : _mapper = SyncRowMapper(_database.typeMapping);

  final AppDatabase _database;
  final SyncRowMapper _mapper;

  late final _tables = {
    for (final table in _database.syncedTables) table.actualTableName: table,
  };

  /// The SQL names of the synced tables, each before those pointing at it.
  List<String> get tables => _tables.keys.toList();

  /// Makes [accountId] the account the rows are exchanged with.
  ///
  /// For the first account, and for another one than before, every row on
  /// the device is queued and the server's rows are taken from the start:
  /// what is here joins what the account has.
  Future<void> bind(String accountId) => _database.transaction(() async {
    final states = _database.syncStates;
    final state = await _database.select(states).getSingleOrNull();
    if (state?.accountId == accountId) return;

    await _database
        .into(states)
        .insertOnConflictUpdate(
          SyncStatesCompanion.insert(
            id: const Value(1),
            accountId: accountId,
            applyingRemote: const Value(false),
            pulledSeq: const Value(0),
            syncedAt: const Value(null),
          ),
        );
    await _database.queueAllRows();
  });

  /// The server's number of the latest change stored here; 0 before any.
  Future<int> readPulledSeq() async {
    final state = await _database
        .select(_database.syncStates)
        .getSingleOrNull();
    return state?.pulledSeq ?? 0;
  }

  /// When the last exchange ended well; null before the first one.
  Future<DateTime?> readSyncedAt() async {
    final state = await _database
        .select(_database.syncStates)
        .getSingleOrNull();
    return state?.syncedAt;
  }

  Future<void> markSynced(DateTime at) => _database
      .update(_database.syncStates)
      .write(SyncStatesCompanion(syncedAt: Value(at)));

  /// Emits after each write to a synced table made through the database,
  /// the store's own writes included.
  Stream<void> watchWrites() => _database.tableUpdates(
    TableUpdateQuery.onAllTables(_database.syncedTables),
  );

  /// The rows of [table] waiting to be sent, oldest change first.
  Future<List<LocalChange>> readChanges(String table) async {
    final changes = _database.syncChanges;
    final rows =
        await (_database.select(changes)
              ..where((change) => change.changedTable.equals(table))
              ..orderBy([(change) => OrderingTerm.asc(change.id)]))
            .get();
    return [
      for (final row in rows)
        (
          id: row.id,
          key: jsonDecode(row.rowKey) as List<Object?>,
          changedAt: row.changedAt,
        ),
    ];
  }

  /// What to send for [changes] of [table]: each row as it is now, or as
  /// deleted when it is gone, with the key the server finds it by.
  Future<List<KeyedRow>> readRows(
    String table,
    List<LocalChange> changes,
  ) async {
    final info = _tables[table]!;
    return [
      for (final change in changes)
        _keyed(info, switch (await _readRow(info, change.key)) {
          final stored? => _mapper.toRemote(info, stored),
          null => _mapper.toRemoteDeleted(info, change.key, change.changedAt),
        }),
    ];
  }

  KeyedRow _keyed(TableInfo<Table, Object?> table, RemoteRow row) =>
      (key: _mapper.remoteKeyOf(table, row), row: row);

  /// Takes [changes] off the queue once sent. A row changed again since it
  /// was read has a new entry, which stays.
  Future<void> clearChanges(List<LocalChange> changes) => (_database.delete(
    _database.syncChanges,
  )..where((change) => change.id.isIn([for (final c in changes) c.id]))).go();

  /// Stores the rows taken from the server, [changes] by table name, and
  /// remembers the number of the latest of them, so the next exchange asks
  /// for what came after. All or nothing. Returns how many rows changed
  /// here.
  ///
  /// The number comes from the rows themselves, never from a question of
  /// its own: a row that reached the server after these were read has a
  /// higher one, and so comes next time.
  ///
  /// The later change of a row wins: the server's row replaces or deletes
  /// the local one when it is newer, or as new and nothing here waits to be
  /// sent for that row. A row whose change here is newer stays, queued.
  Future<int> applyRemote(Map<String, List<RemoteRow>> changes) =>
      _database.transaction(() async {
        final states = _database.syncStates;
        // Quiet triggers: what is stored now came from the server.
        await _database
            .update(states)
            .write(const SyncStatesCompanion(applyingRemote: Value(true)));

        final waiting = await _readWaiting();
        var latest = await readPulledSeq();
        var changed = 0;
        // A table before those pointing at it, so a row finds the one it
        // needs; then the tables only a newer version of the app knows.
        final names = [
          ..._tables.keys,
          ...changes.keys.where((name) => !_tables.containsKey(name)),
        ];
        for (final name in names) {
          final table = _tables[name];
          for (final row in changes[name] ?? const <RemoteRow>[]) {
            latest = math.max(latest, row[SyncColumns.serverSeq]! as int);
            // A row of a table unknown here has nowhere to go, and counts
            // as taken.
            if (table == null) continue;
            if (await _apply(table, row, waiting[name] ?? const {})) changed++;
          }
        }

        await _database
            .update(states)
            .write(
              SyncStatesCompanion(
                applyingRemote: const Value(false),
                pulledSeq: Value(latest),
              ),
            );
        // Also the tables that lost rows with the row they pointed at.
        if (changed > 0) _database.markTablesUpdated(_database.allTables);
        return changed;
      });

  /// Stores one row taken from the server, unless the local one wins.
  /// Returns whether anything changed.
  Future<bool> _apply(
    TableInfo<Table, Object?> table,
    RemoteRow row,
    Map<String, SyncChangeRow> waiting,
  ) async {
    final values = _mapper.toStored(table, row);
    final key = _mapper.keyOf(table, values);
    final remoteAt = _mapper.readMoment(values[SyncColumns.updatedAt]!);
    final deleted = row[SyncColumns.deletedAt] != null;
    final change = waiting[jsonEncode(key)];
    final local = await _readRow(table, key);

    if (local == null) {
      if (deleted) return false;
      // Deleted here after the server's row last changed: the deletion is
      // still to be sent and will win there.
      if (change != null && !change.changedAt.isBefore(remoteAt)) return false;
      if (!await _write(table, _insert(table, values), values.values)) {
        return false;
      }
      await _forget(change);
      return true;
    }

    final localAt = _mapper.readMoment(local[SyncColumns.updatedAt]!);
    final remoteWins =
        remoteAt.isAfter(localAt) ||
        (remoteAt.isAtSameMomentAs(localAt) && change == null);
    if (!remoteWins) return false;

    if (deleted) {
      await _database.customUpdate(
        'DELETE FROM "${table.actualTableName}" WHERE ${_keyFilter(table)}',
        variables: _variables(key),
      );
    } else {
      // The device's own row coming back from the server changes nothing.
      if (values.entries.every((value) => local[value.key] == value.value)) {
        return false;
      }
      final variables = [...values.values, ...key];
      if (!await _write(table, _update(table, values), variables)) {
        return false;
      }
    }
    await _forget(change);
    return true;
  }

  /// Runs [sql], which stores a row of [table]. Returns false when the row
  /// breaks a rule of the local database, e.g. it points at a row deleted
  /// here; such a row is left out.
  Future<bool> _write(
    TableInfo<Table, Object?> table,
    String sql,
    Iterable<Object?> variables,
  ) async {
    try {
      await _database.customUpdate(sql, variables: _variables(variables));
      return true;
    } on Object catch (error, stackTrace) {
      if (mapDriftError(error, stackTrace) is! ConstraintViolationError) {
        rethrow;
      }
      // The table only: the message may quote the row.
      appLog.warning(
        'A row from the server was left out: it breaks a rule of '
        '${table.actualTableName}',
      );
      return false;
    }
  }

  /// `INSERT` of a row with [values].
  static String _insert(
    TableInfo<Table, Object?> table,
    Map<String, Object?> values,
  ) {
    final columns = [for (final name in values.keys) '"$name"'];
    final places = List.filled(values.length, '?');
    return 'INSERT INTO "${table.actualTableName}" (${columns.join(', ')}) '
        'VALUES (${places.join(', ')})';
  }

  /// `UPDATE` of a row to [values]; the row's key follows them in the
  /// variables.
  static String _update(
    TableInfo<Table, Object?> table,
    Map<String, Object?> values,
  ) {
    final columns = [for (final name in values.keys) '"$name" = ?'];
    return 'UPDATE "${table.actualTableName}" SET ${columns.join(', ')} '
        'WHERE ${_keyFilter(table)}';
  }

  Future<Map<String, Object?>?> _readRow(
    TableInfo<Table, Object?> table,
    List<Object?> key,
  ) async {
    final row = await _database
        .customSelect(
          'SELECT * FROM "${table.actualTableName}" '
          'WHERE ${_keyFilter(table)}',
          variables: _variables(key),
        )
        .getSingleOrNull();
    return row?.data;
  }

  /// The queue by table name and row key.
  Future<Map<String, Map<String, SyncChangeRow>>> _readWaiting() async {
    final waiting = <String, Map<String, SyncChangeRow>>{};
    for (final change in await _database.select(_database.syncChanges).get()) {
      // Decoded and encoded again, to be written the way the keys of the
      // server's rows are.
      final key = jsonEncode(jsonDecode(change.rowKey));
      waiting.putIfAbsent(change.changedTable, () => {})[key] = change;
    }
    return waiting;
  }

  /// Takes [change] off the queue: the server's row won over it.
  Future<void> _forget(SyncChangeRow? change) async {
    if (change == null) return;
    await (_database.delete(
      _database.syncChanges,
    )..where((row) => row.id.equals(change.id))).go();
  }

  static String _keyFilter(TableInfo<Table, Object?> table) =>
      [for (final column in table.$primaryKey) '"${column.$name}" = ?']
          .join(' AND ');

  static List<Variable<Object>> _variables(Iterable<Object?> values) => [
    for (final value in values) Variable<Object>(value),
  ];
}
