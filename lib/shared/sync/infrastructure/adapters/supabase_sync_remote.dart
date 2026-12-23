import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/shared/supabase/supabase_errors.dart';
import 'package:gym_force/shared/sync/domain/ports/sync_remote.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// The account's rows in the Supabase database. Which account is decided by
/// the session of [SupabaseClient]: the server shows a user only their rows.
///
/// The server keeps the rows of every table in one, `sync_rows`, each row's
/// columns in a JSON object. It and the `sync_pull` function are made by the
/// migration in `supabase/migrations/`.
class SupabaseSyncRemote implements SyncRemote {
  const SupabaseSyncRemote(this._client);

  final SupabaseClient _client;

  static const _rows = 'sync_rows';

  @override
  Future<Result<Map<String, List<RemoteRow>>>> fetchChanges(int since) =>
      runSupabase(() async {
        // One call, so the rows of all tables are from the same moment: a
        // row is never there without the row it points at. The server gives
        // each row as its columns with those of SyncColumns beside them.
        final Object? answer = await _client.rpc<Object?>(
          'sync_pull',
          params: {'since': since},
        );
        return {
          for (final MapEntry(key: table, value: rows)
              in (answer! as Map<String, Object?>).entries)
            table: [
              for (final row in rows! as List<Object?>)
                Map<String, Object?>.from(row! as Map<Object?, Object?>),
            ],
        };
      });

  @override
  Future<Result<void>> push(String table, List<KeyedRow> rows) =>
      runSupabase(() async {
        // An upsert on the primary key; the server's trigger turns down a
        // row older than its own and merges a newer one into it.
        await _client.from(_rows).upsert([
          for (final (:key, :row) in rows)
            {
              'table_name': table,
              'row_key': key,
              'data': {
                for (final MapEntry(key: column, :value) in row.entries)
                  if (column != SyncColumns.updatedAt &&
                      column != SyncColumns.deletedAt)
                    column: value,
              },
              SyncColumns.updatedAt: row[SyncColumns.updatedAt],
              SyncColumns.deletedAt: row[SyncColumns.deletedAt],
            },
        ]);
      });
}
