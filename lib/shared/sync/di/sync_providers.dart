import 'package:gym_force/shared/database/app_database_provider.dart';
import 'package:gym_force/shared/supabase/supabase_client_provider.dart';
import 'package:gym_force/shared/sync/infrastructure/adapters/supabase_sync_remote.dart';
import 'package:gym_force/shared/sync/infrastructure/drift_sync_store.dart';
import 'package:gym_force/shared/sync/infrastructure/sync_engine.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sync_providers.g.dart';

/// The queue of local changes and the storing of the server's rows.
@Riverpod(keepAlive: true)
DriftSyncStore syncStore(Ref ref) =>
    DriftSyncStore(ref.watch(appDatabaseProvider));

/// The exchange of rows with the account; null in a build without a
/// Supabase project, which keeps its data on the device only.
@Riverpod(keepAlive: true)
SyncEngine? syncEngine(Ref ref) {
  final client = ref.watch(supabaseClientProvider);
  if (client == null) return null;
  return SyncEngine(
    store: ref.watch(syncStoreProvider),
    remote: SupabaseSyncRemote(client),
  );
}
