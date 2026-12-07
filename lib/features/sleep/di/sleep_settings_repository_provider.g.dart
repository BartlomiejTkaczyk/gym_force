// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sleep_settings_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the sleep settings are kept.

@ProviderFor(sleepSettingsRepository)
final sleepSettingsRepositoryProvider = SleepSettingsRepositoryProvider._();

/// Where the sleep settings are kept.

final class SleepSettingsRepositoryProvider
    extends
        $FunctionalProvider<
          SleepSettingsRepository,
          SleepSettingsRepository,
          SleepSettingsRepository
        >
    with $Provider<SleepSettingsRepository> {
  /// Where the sleep settings are kept.
  SleepSettingsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sleepSettingsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sleepSettingsRepositoryHash();

  @$internal
  @override
  $ProviderElement<SleepSettingsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SleepSettingsRepository create(Ref ref) {
    return sleepSettingsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SleepSettingsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SleepSettingsRepository>(value),
    );
  }
}

String _$sleepSettingsRepositoryHash() =>
    r'def78080f6741c6ac54e94a41b17d16c9380b1d4';
