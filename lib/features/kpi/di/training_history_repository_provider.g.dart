// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'training_history_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the KPI Area reads the trainings behind the user.

@ProviderFor(trainingHistoryRepository)
final trainingHistoryRepositoryProvider = TrainingHistoryRepositoryProvider._();

/// Where the KPI Area reads the trainings behind the user.

final class TrainingHistoryRepositoryProvider
    extends
        $FunctionalProvider<
          TrainingHistoryRepository,
          TrainingHistoryRepository,
          TrainingHistoryRepository
        >
    with $Provider<TrainingHistoryRepository> {
  /// Where the KPI Area reads the trainings behind the user.
  TrainingHistoryRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'trainingHistoryRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$trainingHistoryRepositoryHash();

  @$internal
  @override
  $ProviderElement<TrainingHistoryRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  TrainingHistoryRepository create(Ref ref) {
    return trainingHistoryRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TrainingHistoryRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TrainingHistoryRepository>(value),
    );
  }
}

String _$trainingHistoryRepositoryHash() =>
    r'9afe5025377ed3a52885a3fbd137ebc98223786f';
