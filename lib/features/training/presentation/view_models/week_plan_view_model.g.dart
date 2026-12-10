// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'week_plan_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The trainings of the week starting on [weekStart] and their changes.
/// Each change is shown at once and stored; if storing fails, the week is
/// shown as it is stored.

@ProviderFor(WeekPlanViewModel)
final weekPlanViewModelProvider = WeekPlanViewModelFamily._();

/// The trainings of the week starting on [weekStart] and their changes.
/// Each change is shown at once and stored; if storing fails, the week is
/// shown as it is stored.
final class WeekPlanViewModelProvider
    extends $StreamNotifierProvider<WeekPlanViewModel, WeekPlan> {
  /// The trainings of the week starting on [weekStart] and their changes.
  /// Each change is shown at once and stored; if storing fails, the week is
  /// shown as it is stored.
  WeekPlanViewModelProvider._({
    required WeekPlanViewModelFamily super.from,
    required DateTime super.argument,
  }) : super(
         retry: null,
         name: r'weekPlanViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$weekPlanViewModelHash();

  @override
  String toString() {
    return r'weekPlanViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  WeekPlanViewModel create() => WeekPlanViewModel();

  @override
  bool operator ==(Object other) {
    return other is WeekPlanViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$weekPlanViewModelHash() => r'0abef6d4722a22b18f6fa16ba56700ca41e8fd2d';

/// The trainings of the week starting on [weekStart] and their changes.
/// Each change is shown at once and stored; if storing fails, the week is
/// shown as it is stored.

final class WeekPlanViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          WeekPlanViewModel,
          AsyncValue<WeekPlan>,
          WeekPlan,
          Stream<WeekPlan>,
          DateTime
        > {
  WeekPlanViewModelFamily._()
    : super(
        retry: null,
        name: r'weekPlanViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The trainings of the week starting on [weekStart] and their changes.
  /// Each change is shown at once and stored; if storing fails, the week is
  /// shown as it is stored.

  WeekPlanViewModelProvider call(DateTime weekStart) =>
      WeekPlanViewModelProvider._(argument: weekStart, from: this);

  @override
  String toString() => r'weekPlanViewModelProvider';
}

/// The trainings of the week starting on [weekStart] and their changes.
/// Each change is shown at once and stored; if storing fails, the week is
/// shown as it is stored.

abstract class _$WeekPlanViewModel extends $StreamNotifier<WeekPlan> {
  late final _$args = ref.$arg as DateTime;
  DateTime get weekStart => _$args;

  Stream<WeekPlan> build(DateTime weekStart);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<WeekPlan>, WeekPlan>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<WeekPlan>, WeekPlan>,
              AsyncValue<WeekPlan>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
