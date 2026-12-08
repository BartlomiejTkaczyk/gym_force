// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_water_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the water of a day is read and kept.

@ProviderFor(dayWaterRepository)
final dayWaterRepositoryProvider = DayWaterRepositoryProvider._();

/// Where the water of a day is read and kept.

final class DayWaterRepositoryProvider
    extends
        $FunctionalProvider<
          DayWaterRepository,
          DayWaterRepository,
          DayWaterRepository
        >
    with $Provider<DayWaterRepository> {
  /// Where the water of a day is read and kept.
  DayWaterRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dayWaterRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dayWaterRepositoryHash();

  @$internal
  @override
  $ProviderElement<DayWaterRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DayWaterRepository create(Ref ref) {
    return dayWaterRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DayWaterRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DayWaterRepository>(value),
    );
  }
}

String _$dayWaterRepositoryHash() =>
    r'761dc47316b95bfb8d87973a6671a101749dea91';
