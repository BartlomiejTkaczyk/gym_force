// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kpi_status_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The status of KPI on [date]. For now it is the same every day: nothing
/// needs to be done.

@ProviderFor(kpiStatus)
final kpiStatusProvider = KpiStatusFamily._();

/// The status of KPI on [date]. For now it is the same every day: nothing
/// needs to be done.

final class KpiStatusProvider
    extends
        $FunctionalProvider<
          AsyncValue<DayAreaStatus>,
          AsyncValue<DayAreaStatus>,
          AsyncValue<DayAreaStatus>
        >
    with $Provider<AsyncValue<DayAreaStatus>> {
  /// The status of KPI on [date]. For now it is the same every day: nothing
  /// needs to be done.
  KpiStatusProvider._({
    required KpiStatusFamily super.from,
    required DateTime super.argument,
  }) : super(
         retry: null,
         name: r'kpiStatusProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$kpiStatusHash();

  @override
  String toString() {
    return r'kpiStatusProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<AsyncValue<DayAreaStatus>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AsyncValue<DayAreaStatus> create(Ref ref) {
    final argument = this.argument as DateTime;
    return kpiStatus(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<DayAreaStatus> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<DayAreaStatus>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is KpiStatusProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$kpiStatusHash() => r'a62581f038ca91e417eb670af41c2db4164a78e5';

/// The status of KPI on [date]. For now it is the same every day: nothing
/// needs to be done.

final class KpiStatusFamily extends $Family
    with $FunctionalFamilyOverride<AsyncValue<DayAreaStatus>, DateTime> {
  KpiStatusFamily._()
    : super(
        retry: null,
        name: r'kpiStatusProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The status of KPI on [date]. For now it is the same every day: nothing
  /// needs to be done.

  KpiStatusProvider call(DateTime date) =>
      KpiStatusProvider._(argument: date, from: this);

  @override
  String toString() => r'kpiStatusProvider';
}
