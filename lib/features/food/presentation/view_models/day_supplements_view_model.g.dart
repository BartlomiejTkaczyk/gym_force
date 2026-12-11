// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_supplements_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The supplements of [date] and which were taken. A change is shown at
/// once and stored in turn; see [ChangeQueue].

@ProviderFor(DaySupplementsViewModel)
final daySupplementsViewModelProvider = DaySupplementsViewModelFamily._();

/// The supplements of [date] and which were taken. A change is shown at
/// once and stored in turn; see [ChangeQueue].
final class DaySupplementsViewModelProvider
    extends
        $StreamNotifierProvider<DaySupplementsViewModel, List<DaySupplement>> {
  /// The supplements of [date] and which were taken. A change is shown at
  /// once and stored in turn; see [ChangeQueue].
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
    r'28217b91ae6625f3d115f0a631a671187a1fae90';

/// The supplements of [date] and which were taken. A change is shown at
/// once and stored in turn; see [ChangeQueue].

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
  /// once and stored in turn; see [ChangeQueue].

  DaySupplementsViewModelProvider call(DateTime date) =>
      DaySupplementsViewModelProvider._(argument: date, from: this);

  @override
  String toString() => r'daySupplementsViewModelProvider';
}

/// The supplements of [date] and which were taken. A change is shown at
/// once and stored in turn; see [ChangeQueue].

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
