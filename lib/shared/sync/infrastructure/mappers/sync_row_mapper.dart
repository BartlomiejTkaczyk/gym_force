import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:gym_force/shared/sync/domain/ports/sync_remote.dart';

/// Turns a row between the values SQLite stores and the JSON exchanged with
/// the server. Works on any table, from its columns as Drift describes them.
///
/// A moment in time goes as ISO 8601 text in UTC and a yes/no as a JSON
/// boolean; numbers and text, calendar dates among them, go as they are.
class SyncRowMapper {
  const SyncRowMapper(this._types);

  /// How this database stores each type, e.g. a moment as whole seconds.
  final SqlTypes _types;

  /// [stored] as the server takes it: a row that exists.
  RemoteRow toRemote(
    TableInfo<Table, Object?> table,
    Map<String, Object?> stored,
  ) => {
    for (final column in table.$columns)
      column.$name: _toJson(column, stored[column.$name]),
    SyncColumns.deletedAt: null,
  };

  /// What the server takes for the row with [key] deleted at [deletedAt]:
  /// the key and nothing of what the row held.
  RemoteRow toRemoteDeleted(
    TableInfo<Table, Object?> table,
    List<Object?> key,
    DateTime deletedAt,
  ) {
    final keyColumns = table.$primaryKey.toList();
    final at = deletedAt.toUtc().toIso8601String();
    return {
      for (final column in table.$columns) column.$name: null,
      for (final (index, column) in keyColumns.indexed)
        column.$name: _toJson(column, key[index]),
      SyncColumns.updatedAt: at,
      SyncColumns.deletedAt: at,
    };
  }

  /// The values of [row] as SQLite stores them, for the columns of [table]
  /// that [row] has. Columns the table does not know are left out.
  Map<String, Object?> toStored(
    TableInfo<Table, Object?> table,
    RemoteRow row,
  ) => {
    for (final column in table.$columns)
      if (row.containsKey(column.$name))
        column.$name: _toStored(column, row[column.$name]),
  };

  /// The key the server finds [row] of [table] by: the values of the key
  /// columns, as JSON has them, in a JSON list.
  String remoteKeyOf(TableInfo<Table, Object?> table, RemoteRow row) =>
      jsonEncode([for (final column in table.$primaryKey) row[column.$name]]);

  /// The primary key of a row of [table] among its [stored] values, in the
  /// order of the key columns.
  List<Object?> keyOf(
    TableInfo<Table, Object?> table,
    Map<String, Object?> stored,
  ) => [for (final column in table.$primaryKey) stored[column.$name]];

  /// A stored moment in time as a [DateTime].
  DateTime readMoment(Object stored) =>
      _types.read(DriftSqlType.dateTime, stored)!;

  Object? _toJson(GeneratedColumn<Object> column, Object? stored) {
    if (stored == null) return null;
    return switch (column.type) {
      DriftSqlType.dateTime => readMoment(stored).toUtc().toIso8601String(),
      DriftSqlType.bool => _types.read(DriftSqlType.bool, stored),
      DriftSqlType.blob => throw UnsupportedError(
        'Pictures are not exchanged as rows: ${column.$name}',
      ),
      _ => stored,
    };
  }

  Object? _toStored(GeneratedColumn<Object> column, Object? json) {
    if (json == null) return null;
    return switch (column.type) {
      DriftSqlType.dateTime => _types.mapToSqlVariable(
        DateTime.parse(json as String),
      ),
      DriftSqlType.bool => _types.mapToSqlVariable(json as bool),
      _ => json,
    };
  }
}
