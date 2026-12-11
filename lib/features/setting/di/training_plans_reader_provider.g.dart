// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'training_plans_reader_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Reads training plans from a file the user picked.

@ProviderFor(trainingPlansReader)
final trainingPlansReaderProvider = TrainingPlansReaderProvider._();

/// Reads training plans from a file the user picked.

final class TrainingPlansReaderProvider
    extends
        $FunctionalProvider<
          TrainingPlansReader,
          TrainingPlansReader,
          TrainingPlansReader
        >
    with $Provider<TrainingPlansReader> {
  /// Reads training plans from a file the user picked.
  TrainingPlansReaderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'trainingPlansReaderProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$trainingPlansReaderHash();

  @$internal
  @override
  $ProviderElement<TrainingPlansReader> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  TrainingPlansReader create(Ref ref) {
    return trainingPlansReader(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TrainingPlansReader value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TrainingPlansReader>(value),
    );
  }
}

String _$trainingPlansReaderHash() =>
    r'00efa566215ee31ebac7c21bc4b943c7f23b7904';
