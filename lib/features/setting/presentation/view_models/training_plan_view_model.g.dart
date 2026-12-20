// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'training_plan_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The training plan [id] and its changes. Each change is shown at once and
/// stored in turn; see [ChangeQueue].

@ProviderFor(TrainingPlanViewModel)
final trainingPlanViewModelProvider = TrainingPlanViewModelFamily._();

/// The training plan [id] and its changes. Each change is shown at once and
/// stored in turn; see [ChangeQueue].
final class TrainingPlanViewModelProvider
    extends $StreamNotifierProvider<TrainingPlanViewModel, TrainingPlan> {
  /// The training plan [id] and its changes. Each change is shown at once and
  /// stored in turn; see [ChangeQueue].
  TrainingPlanViewModelProvider._({
    required TrainingPlanViewModelFamily super.from,
    required TrainingPlanId super.argument,
  }) : super(
         retry: null,
         name: r'trainingPlanViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$trainingPlanViewModelHash();

  @override
  String toString() {
    return r'trainingPlanViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  TrainingPlanViewModel create() => TrainingPlanViewModel();

  @override
  bool operator ==(Object other) {
    return other is TrainingPlanViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$trainingPlanViewModelHash() =>
    r'78a630acd6101115fa35cf4224f539f77387cef1';

/// The training plan [id] and its changes. Each change is shown at once and
/// stored in turn; see [ChangeQueue].

final class TrainingPlanViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          TrainingPlanViewModel,
          AsyncValue<TrainingPlan>,
          TrainingPlan,
          Stream<TrainingPlan>,
          TrainingPlanId
        > {
  TrainingPlanViewModelFamily._()
    : super(
        retry: null,
        name: r'trainingPlanViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The training plan [id] and its changes. Each change is shown at once and
  /// stored in turn; see [ChangeQueue].

  TrainingPlanViewModelProvider call(TrainingPlanId id) =>
      TrainingPlanViewModelProvider._(argument: id, from: this);

  @override
  String toString() => r'trainingPlanViewModelProvider';
}

/// The training plan [id] and its changes. Each change is shown at once and
/// stored in turn; see [ChangeQueue].

abstract class _$TrainingPlanViewModel extends $StreamNotifier<TrainingPlan> {
  late final _$args = ref.$arg as TrainingPlanId;
  TrainingPlanId get id => _$args;

  Stream<TrainingPlan> build(TrainingPlanId id);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<TrainingPlan>, TrainingPlan>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<TrainingPlan>, TrainingPlan>,
              AsyncValue<TrainingPlan>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
