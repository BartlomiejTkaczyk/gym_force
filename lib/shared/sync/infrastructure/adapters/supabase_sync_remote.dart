import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/shared/supabase/supabase_errors.dart';
import 'package:gym_force/shared/sync/domain/ports/sync_remote.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// The account's rows in the Supabase database. Which account is decided by
/// the session of [SupabaseClient]: the server shows a user only their rows.
///
/// The tables and the `sync_pull` function are made by the migrations in
/// `supabase/migrations/`.
class SupabaseSyncRemote implements SyncRemote {
  const SupabaseSyncRemote(this._client);

  final SupabaseClient _client;

  @override
  Future<Result<Map<String, List<RemoteRow>>>> fetchChanges(int since) =>
      runSupabase(() async {
        // One call, so the rows of all tables are from the same moment: a
        // row is never there without the row it points at.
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
  Future<Result<void>> push(String table, List<RemoteRow> rows) =>
      runSupabase(() async {
        // An upsert on the primary key; the server's trigger turns down a
        // row older than its own.
        await _client.from(table).upsert(rows);
      });
}
