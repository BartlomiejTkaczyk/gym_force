import 'dart:convert';

import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/shared/database/app_database.dart';
import 'package:gym_force/shared/database/change_tracking.dart';
import 'package:gym_force/shared/sync/domain/ports/sync_remote.dart';

/// A stand-in for the server that behaves as the migration in
/// `supabase/migrations/` makes it: rows by table and key, each change
/// numbered, an older change of a row left out, a newer one merged into it,
/// and only the key kept of a deleted row.
///
/// Several devices may share one, as they share an account.
class FakeSyncRemote implements SyncRemote {
  /// Takes the key columns of each table from [database].
  FakeSyncRemote(AppDatabase database)
    : _keyColumns = {
        for (final table in database.syncedTables)
          table.actualTableName: [
            for (final column in table.$primaryKey) column.$name,
          ],
      };

  final Map<String, List<String>> _keyColumns;

  /// The rows by table name and key.
  final Map<String, Map<String, RemoteRow>> _rows = {};
  int _seq = 0;

  /// While set, every call fails with it.
  AppError? failure;

  /// The number each call of [fetchChanges] asked to start after.
  final List<int> asked = [];

  /// What was pushed, call by call.
  final List<({String table, List<RemoteRow> rows})> pushes = [];

  /// The rows of [table], deleted ones too, in the order they first came.
  List<RemoteRow> rowsOf(String table) => [...?_rows[table]?.values];

  /// Stores [row] as another device would: one call of [push].
  Future<void> put(String table, RemoteRow row) async {
    // A table the app does not know, as a newer version of it may add, is
    // taken to have the key "id".
    final columns = _keyColumns[table] ?? const ['id'];
    final key = jsonEncode([for (final column in columns) row[column]]);
    await push(table, [(key: key, row: row)]);
    pushes.removeLast();
  }

  @override
  Future<Result<Map<String, List<RemoteRow>>>> fetchChanges(int since) async {
    if (failure case final failure?) return Err(failure);
    asked.add(since);
    final changes = <String, List<RemoteRow>>{};
    for (final MapEntry(key: table, value: rows) in _rows.entries) {
      final changed = [
        for (final row in rows.values)
          if ((row[SyncColumns.serverSeq]! as int) > since) {...row},
      ];
      if (changed.isNotEmpty) changes[table] = changed;
    }
    return Ok(changes);
  }

  @override
  Future<Result<void>> push(String table, List<KeyedRow> rows) async {
    if (failure case final failure?) return Err(failure);
    pushes.add((table: table, rows: [for (final (:row, key: _) in rows) row]));
    final stored = _rows.putIfAbsent(table, () => {});
    for (final (:key, :row) in rows) {
      final current = stored[key];
      if (current != null && _changedAt(row).isBefore(_changedAt(current))) {
        continue;
      }
      final merged = row[SyncColumns.deletedAt] != null
          // The key has no empty values; the rest of the row goes.
          ? {
              for (final MapEntry(key: column, :value) in row.entries)
                column: ?value,
            }
          // A column the row does not carry keeps its value.
          : {...?current, ...row};
      stored[key] = {...merged, SyncColumns.serverSeq: ++_seq};
    }
    return const Ok(null);
  }

  static DateTime _changedAt(RemoteRow row) =>
      DateTime.parse(row[SyncColumns.updatedAt]! as String);
}
