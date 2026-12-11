// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sleep_targets_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the sleep goal and the usual time to fall asleep are read.

@ProviderFor(sleepTargetsRepository)
final sleepTargetsRepositoryProvider = SleepTargetsRepositoryProvider._();

/// Where the sleep goal and the usual time to fall asleep are read.

final class SleepTargetsRepositoryProvider
    extends
        $FunctionalProvider<
          SleepTargetsRepository,
          SleepTargetsRepository,
          SleepTargetsRepository
        >
    with $Provider<SleepTargetsRepository> {
  /// Where the sleep goal and the usual time to fall asleep are read.
  SleepTargetsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sleepTargetsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sleepTargetsRepositoryHash();

  @$internal
  @override
  $ProviderElement<SleepTargetsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SleepTargetsRepository create(Ref ref) {
    return sleepTargetsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SleepTargetsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SleepTargetsRepository>(value),
    );
  }
}

String _$sleepTargetsRepositoryHash() =>
    r'2d1b718edf14bd58d51120d6a747a48322eb9d40';
