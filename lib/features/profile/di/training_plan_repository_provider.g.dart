// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'training_plan_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the training plans A and B are kept.

@ProviderFor(trainingPlanRepository)
final trainingPlanRepositoryProvider = TrainingPlanRepositoryProvider._();

/// Where the training plans A and B are kept.

final class TrainingPlanRepositoryProvider
    extends
        $FunctionalProvider<
          TrainingPlanRepository,
          TrainingPlanRepository,
          TrainingPlanRepository
        >
    with $Provider<TrainingPlanRepository> {
  /// Where the training plans A and B are kept.
  TrainingPlanRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'trainingPlanRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$trainingPlanRepositoryHash();

  @$internal
  @override
  $ProviderElement<TrainingPlanRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  TrainingPlanRepository create(Ref ref) {
    return trainingPlanRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TrainingPlanRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TrainingPlanRepository>(value),
    );
  }
}

String _$trainingPlanRepositoryHash() =>
    r'59a17b94c0b4c73b47c6cd758c2c92972ff7f65f';
