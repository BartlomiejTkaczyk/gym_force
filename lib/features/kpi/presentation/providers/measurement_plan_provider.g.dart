// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'measurement_plan_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What the KPI settings say about when to measure, now and after every
/// change.

@ProviderFor(measurementPlan)
final measurementPlanProvider = MeasurementPlanProvider._();

/// What the KPI settings say about when to measure, now and after every
/// change.

final class MeasurementPlanProvider
    extends
        $FunctionalProvider<
          AsyncValue<MeasurementPlan>,
          MeasurementPlan,
          Stream<MeasurementPlan>
        >
    with $FutureModifier<MeasurementPlan>, $StreamProvider<MeasurementPlan> {
  /// What the KPI settings say about when to measure, now and after every
  /// change.
  MeasurementPlanProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'measurementPlanProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$measurementPlanHash();

  @$internal
  @override
  $StreamProviderElement<MeasurementPlan> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<MeasurementPlan> create(Ref ref) {
    return measurementPlan(ref);
  }
}

String _$measurementPlanHash() => r'b073ddbff801c146b64ab9e37e08112ad5b87c35';
