// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'training_session_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The training on [date] on the training screen; null until a plan is
/// chosen for it. Each change in it is shown at once and stored; if
/// storing fails, the training is shown as it is stored.
///
/// A change to a set names its exercise: the exercise open may be another
/// one by the time the change comes, e.g. from a dialog left open.

@ProviderFor(TrainingSessionViewModel)
final trainingSessionViewModelProvider = TrainingSessionViewModelFamily._();

/// The training on [date] on the training screen; null until a plan is
/// chosen for it. Each change in it is shown at once and stored; if
/// storing fails, the training is shown as it is stored.
///
/// A change to a set names its exercise: the exercise open may be another
/// one by the time the change comes, e.g. from a dialog left open.
final class TrainingSessionViewModelProvider
    extends
        $StreamNotifierProvider<TrainingSessionViewModel, TrainingSession?> {
  /// The training on [date] on the training screen; null until a plan is
  /// chosen for it. Each change in it is shown at once and stored; if
  /// storing fails, the training is shown as it is stored.
  ///
  /// A change to a set names its exercise: the exercise open may be another
  /// one by the time the change comes, e.g. from a dialog left open.
  TrainingSessionViewModelProvider._({
    required TrainingSessionViewModelFamily super.from,
    required DateTime super.argument,
  }) : super(
         retry: null,
         name: r'trainingSessionViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$trainingSessionViewModelHash();

  @override
  String toString() {
    return r'trainingSessionViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  TrainingSessionViewModel create() => TrainingSessionViewModel();

  @override
  bool operator ==(Object other) {
    return other is TrainingSessionViewModelProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$trainingSessionViewModelHash() =>
    r'9e6f03046a0f342a72d9b71ed12f4cbe209b6b79';

/// The training on [date] on the training screen; null until a plan is
/// chosen for it. Each change in it is shown at once and stored; if
/// storing fails, the training is shown as it is stored.
///
/// A change to a set names its exercise: the exercise open may be another
/// one by the time the change comes, e.g. from a dialog left open.

final class TrainingSessionViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          TrainingSessionViewModel,
          AsyncValue<TrainingSession?>,
          TrainingSession?,
          Stream<TrainingSession?>,
          DateTime
        > {
  TrainingSessionViewModelFamily._()
    : super(
        retry: null,
        name: r'trainingSessionViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The training on [date] on the training screen; null until a plan is
  /// chosen for it. Each change in it is shown at once and stored; if
  /// storing fails, the training is shown as it is stored.
  ///
  /// A change to a set names its exercise: the exercise open may be another
  /// one by the time the change comes, e.g. from a dialog left open.

  TrainingSessionViewModelProvider call(DateTime date) =>
      TrainingSessionViewModelProvider._(argument: date, from: this);

  @override
  String toString() => r'trainingSessionViewModelProvider';
}

/// The training on [date] on the training screen; null until a plan is
/// chosen for it. Each change in it is shown at once and stored; if
/// storing fails, the training is shown as it is stored.
///
/// A change to a set names its exercise: the exercise open may be another
/// one by the time the change comes, e.g. from a dialog left open.

abstract class _$TrainingSessionViewModel
    extends $StreamNotifier<TrainingSession?> {
  late final _$args = ref.$arg as DateTime;
  DateTime get date => _$args;

  Stream<TrainingSession?> build(DateTime date);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<TrainingSession?>, TrainingSession?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<TrainingSession?>, TrainingSession?>,
              AsyncValue<TrainingSession?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
