// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The queue of local changes and the storing of the server's rows.

@ProviderFor(syncStore)
final syncStoreProvider = SyncStoreProvider._();

/// The queue of local changes and the storing of the server's rows.

final class SyncStoreProvider
    extends $FunctionalProvider<DriftSyncStore, DriftSyncStore, DriftSyncStore>
    with $Provider<DriftSyncStore> {
  /// The queue of local changes and the storing of the server's rows.
  SyncStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncStoreHash();

  @$internal
  @override
  $ProviderElement<DriftSyncStore> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DriftSyncStore create(Ref ref) {
    return syncStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DriftSyncStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DriftSyncStore>(value),
    );
  }
}

String _$syncStoreHash() => r'24e4bad9617952908ec2689e4f2505312d737ddf';

/// The exchange of rows with the account; null in a build without a
/// Supabase project, which keeps its data on the device only.

@ProviderFor(syncEngine)
final syncEngineProvider = SyncEngineProvider._();

/// The exchange of rows with the account; null in a build without a
/// Supabase project, which keeps its data on the device only.

final class SyncEngineProvider
    extends $FunctionalProvider<SyncEngine?, SyncEngine?, SyncEngine?>
    with $Provider<SyncEngine?> {
  /// The exchange of rows with the account; null in a build without a
  /// Supabase project, which keeps its data on the device only.
  SyncEngineProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncEngineProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncEngineHash();

  @$internal
  @override
  $ProviderElement<SyncEngine?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SyncEngine? create(Ref ref) {
    return syncEngine(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SyncEngine? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SyncEngine?>(value),
    );
  }
}

String _$syncEngineHash() => r'd10029a32a6550765ebee1dee1f924f6a45b084d';
