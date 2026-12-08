// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_supplements_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The supplements of [date] and which were taken. A change is shown at
/// once and stored; if storing fails, it is taken back.

@ProviderFor(DaySupplementsViewModel)
final daySupplementsViewModelProvider = DaySupplementsViewModelFamily._();

/// The supplements of [date] and which were taken. A change is shown at
/// once and stored; if storing fails, it is taken back.
final class DaySupplementsViewModelProvider
    extends
        $StreamNotifierProvider<DaySupplementsViewModel, List<DaySupplement>> {
  /// The supplements of [date] and which were taken. A change is shown at
  /// once and stored; if storing fails, it is taken back.
  DaySupplementsViewModelProvider._({
    required DaySupplementsViewModelFamily super.from,
    required DateTime super.argument,
  }) : super(
         retry: null,
         name: r'daySupplementsViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$daySupplementsViewModelHash();

  @override
  String toString() {
    return r'daySupplementsViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  DaySupplementsViewModel create() => DaySupplementsViewModel();

  @override
  bool operator ==(Object other) {
    return other is DaySupplementsViewModelProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$daySupplementsViewModelHash() =>
    r'b1069cbd9fdf402b0c6a237d599a1b73db5f005d';

/// The supplements of [date] and which were taken. A change is shown at
/// once and stored; if storing fails, it is taken back.

final class DaySupplementsViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          DaySupplementsViewModel,
          AsyncValue<List<DaySupplement>>,
          List<DaySupplement>,
          Stream<List<DaySupplement>>,
          DateTime
        > {
  DaySupplementsViewModelFamily._()
    : super(
        retry: null,
        name: r'daySupplementsViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The supplements of [date] and which were taken. A change is shown at
  /// once and stored; if storing fails, it is taken back.

  DaySupplementsViewModelProvider call(DateTime date) =>
      DaySupplementsViewModelProvider._(argument: date, from: this);

  @override
  String toString() => r'daySupplementsViewModelProvider';
}

/// The supplements of [date] and which were taken. A change is shown at
/// once and stored; if storing fails, it is taken back.

abstract class _$DaySupplementsViewModel
    extends $StreamNotifier<List<DaySupplement>> {
  late final _$args = ref.$arg as DateTime;
  DateTime get date => _$args;

  Stream<List<DaySupplement>> build(DateTime date);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<DaySupplement>>, List<DaySupplement>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<DaySupplement>>, List<DaySupplement>>,
              AsyncValue<List<DaySupplement>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
