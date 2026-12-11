// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'training_history_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The trainings behind the user, now and after every change.

@ProviderFor(trainingHistory)
final trainingHistoryProvider = TrainingHistoryProvider._();

/// The trainings behind the user, now and after every change.

final class TrainingHistoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<TrainingHistory>,
          TrainingHistory,
          Stream<TrainingHistory>
        >
    with $FutureModifier<TrainingHistory>, $StreamProvider<TrainingHistory> {
  /// The trainings behind the user, now and after every change.
  TrainingHistoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'trainingHistoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$trainingHistoryHash();

  @$internal
  @override
  $StreamProviderElement<TrainingHistory> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<TrainingHistory> create(Ref ref) {
    return trainingHistory(ref);
  }
}

String _$trainingHistoryHash() => r'f1a04e38d8edc475ab086b6c63f2c6b472cdef68';
