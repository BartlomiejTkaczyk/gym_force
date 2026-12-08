// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'training_week_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the training plans of the weeks are kept.

@ProviderFor(trainingWeekRepository)
final trainingWeekRepositoryProvider = TrainingWeekRepositoryProvider._();

/// Where the training plans of the weeks are kept.

final class TrainingWeekRepositoryProvider
    extends
        $FunctionalProvider<
          TrainingWeekRepository,
          TrainingWeekRepository,
          TrainingWeekRepository
        >
    with $Provider<TrainingWeekRepository> {
  /// Where the training plans of the weeks are kept.
  TrainingWeekRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'trainingWeekRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$trainingWeekRepositoryHash();

  @$internal
  @override
  $ProviderElement<TrainingWeekRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  TrainingWeekRepository create(Ref ref) {
    return trainingWeekRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TrainingWeekRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TrainingWeekRepository>(value),
    );
  }
}

String _$trainingWeekRepositoryHash() =>
    r'f48b28fc22bdad44329a73a3d0394d08df00bfec';
