// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_measurement_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the weigh-ins and the circumferences are kept.

@ProviderFor(bodyMeasurementRepository)
final bodyMeasurementRepositoryProvider = BodyMeasurementRepositoryProvider._();

/// Where the weigh-ins and the circumferences are kept.

final class BodyMeasurementRepositoryProvider
    extends
        $FunctionalProvider<
          BodyMeasurementRepository,
          BodyMeasurementRepository,
          BodyMeasurementRepository
        >
    with $Provider<BodyMeasurementRepository> {
  /// Where the weigh-ins and the circumferences are kept.
  BodyMeasurementRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bodyMeasurementRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bodyMeasurementRepositoryHash();

  @$internal
  @override
  $ProviderElement<BodyMeasurementRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BodyMeasurementRepository create(Ref ref) {
    return bodyMeasurementRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BodyMeasurementRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BodyMeasurementRepository>(value),
    );
  }
}

String _$bodyMeasurementRepositoryHash() =>
    r'cd5c7347d04ccb75c4e7cd39ab7154999dbcbcf3';
