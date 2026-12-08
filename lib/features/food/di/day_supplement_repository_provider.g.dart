// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_supplement_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the supplements of a day are read and their intakes kept.

@ProviderFor(daySupplementRepository)
final daySupplementRepositoryProvider = DaySupplementRepositoryProvider._();

/// Where the supplements of a day are read and their intakes kept.

final class DaySupplementRepositoryProvider
    extends
        $FunctionalProvider<
          DaySupplementRepository,
          DaySupplementRepository,
          DaySupplementRepository
        >
    with $Provider<DaySupplementRepository> {
  /// Where the supplements of a day are read and their intakes kept.
  DaySupplementRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'daySupplementRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$daySupplementRepositoryHash();

  @$internal
  @override
  $ProviderElement<DaySupplementRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DaySupplementRepository create(Ref ref) {
    return daySupplementRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DaySupplementRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DaySupplementRepository>(value),
    );
  }
}

String _$daySupplementRepositoryHash() =>
    r'47578b047c58574182b9fcde53ea3e3f0f627da4';
