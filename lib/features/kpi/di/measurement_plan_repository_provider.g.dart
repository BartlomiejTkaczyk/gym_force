// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'measurement_plan_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the measurement plan is read from the KPI settings.

@ProviderFor(measurementPlanRepository)
final measurementPlanRepositoryProvider = MeasurementPlanRepositoryProvider._();

/// Where the measurement plan is read from the KPI settings.

final class MeasurementPlanRepositoryProvider
    extends
        $FunctionalProvider<
          MeasurementPlanRepository,
          MeasurementPlanRepository,
          MeasurementPlanRepository
        >
    with $Provider<MeasurementPlanRepository> {
  /// Where the measurement plan is read from the KPI settings.
  MeasurementPlanRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'measurementPlanRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$measurementPlanRepositoryHash();

  @$internal
  @override
  $ProviderElement<MeasurementPlanRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MeasurementPlanRepository create(Ref ref) {
    return measurementPlanRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MeasurementPlanRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MeasurementPlanRepository>(value),
    );
  }
}

String _$measurementPlanRepositoryHash() =>
    r'7f08b24cbda35bf17b11f712a4d5077aa9052fd7';
