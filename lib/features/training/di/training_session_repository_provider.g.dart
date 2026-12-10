// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'training_session_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where what is done in the trainings is read and kept.

@ProviderFor(trainingSessionRepository)
final trainingSessionRepositoryProvider = TrainingSessionRepositoryProvider._();

/// Where what is done in the trainings is read and kept.

final class TrainingSessionRepositoryProvider
    extends
        $FunctionalProvider<
          TrainingSessionRepository,
          TrainingSessionRepository,
          TrainingSessionRepository
        >
    with $Provider<TrainingSessionRepository> {
  /// Where what is done in the trainings is read and kept.
  TrainingSessionRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'trainingSessionRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$trainingSessionRepositoryHash();

  @$internal
  @override
  $ProviderElement<TrainingSessionRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  TrainingSessionRepository create(Ref ref) {
    return trainingSessionRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TrainingSessionRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TrainingSessionRepository>(value),
    );
  }
}

String _$trainingSessionRepositoryHash() =>
    r'b77f2371fd710c87bf54c210a7323534ba379850';
