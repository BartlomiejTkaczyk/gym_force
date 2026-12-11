// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'training_week_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The training plan of the current week and its changes. Each change is
/// shown at once and stored in turn, see [ChangeQueue]; a new week starts
/// with the plan of the last one.

@ProviderFor(TrainingWeekViewModel)
final trainingWeekViewModelProvider = TrainingWeekViewModelProvider._();

/// The training plan of the current week and its changes. Each change is
/// shown at once and stored in turn, see [ChangeQueue]; a new week starts
/// with the plan of the last one.
final class TrainingWeekViewModelProvider
    extends $StreamNotifierProvider<TrainingWeekViewModel, TrainingWeek> {
  /// The training plan of the current week and its changes. Each change is
  /// shown at once and stored in turn, see [ChangeQueue]; a new week starts
  /// with the plan of the last one.
  TrainingWeekViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'trainingWeekViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$trainingWeekViewModelHash();

  @$internal
  @override
  TrainingWeekViewModel create() => TrainingWeekViewModel();
}

String _$trainingWeekViewModelHash() =>
    r'88cfe2a2cfa5a85561cd11570094a696f12988a1';

/// The training plan of the current week and its changes. Each change is
/// shown at once and stored in turn, see [ChangeQueue]; a new week starts
/// with the plan of the last one.

abstract class _$TrainingWeekViewModel extends $StreamNotifier<TrainingWeek> {
  Stream<TrainingWeek> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<TrainingWeek>, TrainingWeek>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<TrainingWeek>, TrainingWeek>,
              AsyncValue<TrainingWeek>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
