// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'week_plan_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The trainings of the week starting on [weekStart].
///
/// The week is made up and kept only in memory: nothing about a week's
/// trainings is stored yet.

@ProviderFor(WeekPlanViewModel)
final weekPlanViewModelProvider = WeekPlanViewModelFamily._();

/// The trainings of the week starting on [weekStart].
///
/// The week is made up and kept only in memory: nothing about a week's
/// trainings is stored yet.
final class WeekPlanViewModelProvider
    extends $NotifierProvider<WeekPlanViewModel, WeekPlan> {
  /// The trainings of the week starting on [weekStart].
  ///
  /// The week is made up and kept only in memory: nothing about a week's
  /// trainings is stored yet.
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

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WeekPlan value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WeekPlan>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is WeekPlanViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$weekPlanViewModelHash() => r'4921fbeb075b6e0ffc0cc70dec5d6bd273884399';

/// The trainings of the week starting on [weekStart].
///
/// The week is made up and kept only in memory: nothing about a week's
/// trainings is stored yet.

final class WeekPlanViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          WeekPlanViewModel,
          WeekPlan,
          WeekPlan,
          WeekPlan,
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

  /// The trainings of the week starting on [weekStart].
  ///
  /// The week is made up and kept only in memory: nothing about a week's
  /// trainings is stored yet.

  WeekPlanViewModelProvider call(DateTime weekStart) =>
      WeekPlanViewModelProvider._(argument: weekStart, from: this);

  @override
  String toString() => r'weekPlanViewModelProvider';
}

/// The trainings of the week starting on [weekStart].
///
/// The week is made up and kept only in memory: nothing about a week's
/// trainings is stored yet.

abstract class _$WeekPlanViewModel extends $Notifier<WeekPlan> {
  late final _$args = ref.$arg as DateTime;
  DateTime get weekStart => _$args;

  WeekPlan build(DateTime weekStart);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<WeekPlan, WeekPlan>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<WeekPlan, WeekPlan>,
              WeekPlan,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
