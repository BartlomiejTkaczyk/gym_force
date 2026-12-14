import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/shared/database/app_database.dart';
import 'package:gym_force/shared/database/change_tracking.dart';

/// The server keeps a copy of every synced table. A column added to a local
/// table and not to the server's makes every exchange fail, so this test
/// compares the two: the local tables as Drift describes them with the
/// tables the migrations in `supabase/migrations/` create.
void main() {
  late AppDatabase database;
  late Map<String, _ServerTable> server;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    server = _readServerTables();
  });

  test('the server has every synced table, tracked', () {
    for (final table in database.syncedTables) {
      final name = table.actualTableName;
      expect(server, contains(name), reason: 'No table $name on the server.');
      expect(
        server[name]!.tracked,
        isTrue,
        reason: "$name needs select public.sync_track('$name').",
      );
    }
  });

  test('each table has the columns of the local one, of the same kind', () {
    for (final table in database.syncedTables) {
      final name = table.actualTableName;
      final columns = server[name]!.columns;

      for (final column in table.$columns) {
        expect(
          columns[column.$name],
          _serverTypeOf(column),
          reason: 'Column $name.${column.$name} on the server.',
        );
      }
    }
  });

  test('each table has the columns synchronisation adds', () {
    for (final table in database.syncedTables) {
      final columns = server[table.actualTableName]!.columns;

      expect(columns['user_id'], 'uuid', reason: table.actualTableName);
      expect(
        columns['deleted_at'],
        'timestamptz',
        reason: table.actualTableName,
      );
      expect(columns['server_seq'], 'bigint', reason: table.actualTableName);
    }
  });

  test('the key is the user and the local key', () {
    for (final table in database.syncedTables) {
      expect(server[table.actualTableName]!.primaryKey, [
        'user_id',
        for (final column in table.$primaryKey) column.$name,
      ], reason: table.actualTableName);
    }
  });

  test('only what belongs to the key and the change time must be filled', () {
    // A deleted row is kept with its other columns emptied.
    for (final table in database.syncedTables) {
      final serverTable = server[table.actualTableName]!;
      final mayBeEmpty = {
        for (final column in table.$columns)
          if (!table.$primaryKey.contains(column) &&
              column.$name != 'updated_at')
            column.$name,
      };

      expect(
        serverTable.required.intersection(mayBeEmpty),
        isEmpty,
        reason: table.actualTableName,
      );
    }
  });
}

/// The PostgreSQL type that holds what [column] holds locally.
String _serverTypeOf(GeneratedColumn<Object> column) => switch (column.type) {
  DriftSqlType.dateTime => 'timestamptz',
  DriftSqlType.bool => 'boolean',
  DriftSqlType.int => 'integer',
  // A calendar date is text locally; its name ends with "date".
  DriftSqlType.string when column.$name.endsWith('_date') => 'date',
  DriftSqlType.string => 'text',
  final other => fail('No server type for $other (${column.$name}).'),
};

class _ServerTable {
  final columns = <String, String>{};
  final required = <String>{};
  var primaryKey = <String>[];
  var tracked = false;
}

/// The tables the migrations create, read from their SQL.
Map<String, _ServerTable> _readServerTables() {
  final tables = <String, _ServerTable>{};
  final files =
      Directory('supabase/migrations')
          .listSync()
          .whereType<File>()
          .where((file) => file.path.endsWith('.sql'))
          .toList()
        ..sort((a, b) => a.path.compareTo(b.path));

  for (final file in files) {
    final sql = file.readAsStringSync();

    final created = RegExp(
      r'create table public\.(\w+) \((.*?)\n\);',
      dotAll: true,
    );
    for (final match in created.allMatches(sql)) {
      final table = tables[match[1]!] = _ServerTable();
      for (final line in match[2]!.split('\n')) {
        final definition = line.trim();
        if (definition.isEmpty || definition.startsWith('--')) continue;

        final key = RegExp(r'^primary key \((.*)\)').firstMatch(definition);
        if (key != null) {
          table.primaryKey = [
            for (final column in key[1]!.split(',')) column.trim(),
          ];
          continue;
        }
        final column = RegExp(r'^(\w+) (\w+)').firstMatch(definition)!;
        table.columns[column[1]!] = column[2]!;
        if (definition.contains('not null') ||
            definition.contains('primary key')) {
          table.required.add(column[1]!);
        }
      }
    }

    final added = RegExp(
      r'alter table public\.(\w+) add column (\w+) (\w+)([^;]*);',
    );
    for (final match in added.allMatches(sql)) {
      final table = tables[match[1]!]!;
      table.columns[match[2]!] = match[3]!;
      if (match[4]!.contains('not null')) table.required.add(match[2]!);
    }

    for (final match in RegExp(
      r"select public\.sync_track\('(\w+)'\)",
    ).allMatches(sql)) {
      tables[match[1]!]?.tracked = true;
    }
  }
  return tables;
}
