// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_nutrition_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The calories and macros of [date]. A change is shown at once and stored;
/// if storing fails, it is taken back.

@ProviderFor(DayNutritionViewModel)
final dayNutritionViewModelProvider = DayNutritionViewModelFamily._();

/// The calories and macros of [date]. A change is shown at once and stored;
/// if storing fails, it is taken back.
final class DayNutritionViewModelProvider
    extends $StreamNotifierProvider<DayNutritionViewModel, DayNutrition> {
  /// The calories and macros of [date]. A change is shown at once and stored;
  /// if storing fails, it is taken back.
  DayNutritionViewModelProvider._({
    required DayNutritionViewModelFamily super.from,
    required DateTime super.argument,
  }) : super(
         retry: null,
         name: r'dayNutritionViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$dayNutritionViewModelHash();

  @override
  String toString() {
    return r'dayNutritionViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  DayNutritionViewModel create() => DayNutritionViewModel();

  @override
  bool operator ==(Object other) {
    return other is DayNutritionViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$dayNutritionViewModelHash() =>
    r'22e58798c05ad5645354b5727de77664e749eea0';

/// The calories and macros of [date]. A change is shown at once and stored;
/// if storing fails, it is taken back.

final class DayNutritionViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          DayNutritionViewModel,
          AsyncValue<DayNutrition>,
          DayNutrition,
          Stream<DayNutrition>,
          DateTime
        > {
  DayNutritionViewModelFamily._()
    : super(
        retry: null,
        name: r'dayNutritionViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The calories and macros of [date]. A change is shown at once and stored;
  /// if storing fails, it is taken back.

  DayNutritionViewModelProvider call(DateTime date) =>
      DayNutritionViewModelProvider._(argument: date, from: this);

  @override
  String toString() => r'dayNutritionViewModelProvider';
}

/// The calories and macros of [date]. A change is shown at once and stored;
/// if storing fails, it is taken back.

abstract class _$DayNutritionViewModel extends $StreamNotifier<DayNutrition> {
  late final _$args = ref.$arg as DateTime;
  DateTime get date => _$args;

  Stream<DayNutrition> build(DateTime date);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<DayNutrition>, DayNutrition>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<DayNutrition>, DayNutrition>,
              AsyncValue<DayNutrition>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
