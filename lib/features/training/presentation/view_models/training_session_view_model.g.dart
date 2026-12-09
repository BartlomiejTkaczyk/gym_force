// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'training_session_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Today's training on the training screen; null until a plan is chosen.
///
/// It is kept only in memory, so it stays while the user looks at Home
/// and is gone when the app closes: nothing about it is stored yet.

@ProviderFor(TrainingSessionViewModel)
final trainingSessionViewModelProvider = TrainingSessionViewModelProvider._();

/// Today's training on the training screen; null until a plan is chosen.
///
/// It is kept only in memory, so it stays while the user looks at Home
/// and is gone when the app closes: nothing about it is stored yet.
final class TrainingSessionViewModelProvider
    extends $NotifierProvider<TrainingSessionViewModel, TrainingSession?> {
  /// Today's training on the training screen; null until a plan is chosen.
  ///
  /// It is kept only in memory, so it stays while the user looks at Home
  /// and is gone when the app closes: nothing about it is stored yet.
  TrainingSessionViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'trainingSessionViewModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$trainingSessionViewModelHash();

  @$internal
  @override
  TrainingSessionViewModel create() => TrainingSessionViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TrainingSession? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TrainingSession?>(value),
    );
  }
}

String _$trainingSessionViewModelHash() =>
    r'f257434afbf4f1e12c03906077d965edd7d462a5';

/// Today's training on the training screen; null until a plan is chosen.
///
/// It is kept only in memory, so it stays while the user looks at Home
/// and is gone when the app closes: nothing about it is stored yet.

abstract class _$TrainingSessionViewModel extends $Notifier<TrainingSession?> {
  TrainingSession? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<TrainingSession?, TrainingSession?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TrainingSession?, TrainingSession?>,
              TrainingSession?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
