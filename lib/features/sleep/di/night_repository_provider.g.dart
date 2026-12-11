// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'night_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the user's nights are read and kept.

@ProviderFor(nightRepository)
final nightRepositoryProvider = NightRepositoryProvider._();

/// Where the user's nights are read and kept.

final class NightRepositoryProvider
    extends
        $FunctionalProvider<NightRepository, NightRepository, NightRepository>
    with $Provider<NightRepository> {
  /// Where the user's nights are read and kept.
  NightRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nightRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nightRepositoryHash();

  @$internal
  @override
  $ProviderElement<NightRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NightRepository create(Ref ref) {
    return nightRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NightRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NightRepository>(value),
    );
  }
}

String _$nightRepositoryHash() => r'c34dfbeb7304c4a95fb58ff1a5d38667a0d33384';
