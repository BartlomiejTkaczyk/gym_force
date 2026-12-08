// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_water_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The water of [date]. A change is shown at once and stored; if storing
/// fails, it is taken back.

@ProviderFor(DayWaterViewModel)
final dayWaterViewModelProvider = DayWaterViewModelFamily._();

/// The water of [date]. A change is shown at once and stored; if storing
/// fails, it is taken back.
final class DayWaterViewModelProvider
    extends $StreamNotifierProvider<DayWaterViewModel, DayWater> {
  /// The water of [date]. A change is shown at once and stored; if storing
  /// fails, it is taken back.
  DayWaterViewModelProvider._({
    required DayWaterViewModelFamily super.from,
    required DateTime super.argument,
  }) : super(
         retry: null,
         name: r'dayWaterViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$dayWaterViewModelHash();

  @override
  String toString() {
    return r'dayWaterViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  DayWaterViewModel create() => DayWaterViewModel();

  @override
  bool operator ==(Object other) {
    return other is DayWaterViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$dayWaterViewModelHash() => r'6982f2fa6941600975b15283d92af93e4953e742';

/// The water of [date]. A change is shown at once and stored; if storing
/// fails, it is taken back.

final class DayWaterViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          DayWaterViewModel,
          AsyncValue<DayWater>,
          DayWater,
          Stream<DayWater>,
          DateTime
        > {
  DayWaterViewModelFamily._()
    : super(
        retry: null,
        name: r'dayWaterViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The water of [date]. A change is shown at once and stored; if storing
  /// fails, it is taken back.

  DayWaterViewModelProvider call(DateTime date) =>
      DayWaterViewModelProvider._(argument: date, from: this);

  @override
  String toString() => r'dayWaterViewModelProvider';
}

/// The water of [date]. A change is shown at once and stored; if storing
/// fails, it is taken back.

abstract class _$DayWaterViewModel extends $StreamNotifier<DayWater> {
  late final _$args = ref.$arg as DateTime;
  DateTime get date => _$args;

  Stream<DayWater> build(DateTime date);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<DayWater>, DayWater>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<DayWater>, DayWater>,
              AsyncValue<DayWater>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
