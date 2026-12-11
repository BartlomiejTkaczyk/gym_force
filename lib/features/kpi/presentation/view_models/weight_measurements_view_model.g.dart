// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weight_measurements_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Every weigh-in, oldest first, and the way to add one.

@ProviderFor(WeightMeasurementsViewModel)
final weightMeasurementsViewModelProvider =
    WeightMeasurementsViewModelProvider._();

/// Every weigh-in, oldest first, and the way to add one.
final class WeightMeasurementsViewModelProvider
    extends
        $StreamNotifierProvider<
          WeightMeasurementsViewModel,
          List<WeightMeasurement>
        > {
  /// Every weigh-in, oldest first, and the way to add one.
  WeightMeasurementsViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'weightMeasurementsViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$weightMeasurementsViewModelHash();

  @$internal
  @override
  WeightMeasurementsViewModel create() => WeightMeasurementsViewModel();
}

String _$weightMeasurementsViewModelHash() =>
    r'6ce22e56e9d9e45acf026c1fc96fda33f068481d';

/// Every weigh-in, oldest first, and the way to add one.

abstract class _$WeightMeasurementsViewModel
    extends $StreamNotifier<List<WeightMeasurement>> {
  Stream<List<WeightMeasurement>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<WeightMeasurement>>,
              List<WeightMeasurement>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<WeightMeasurement>>,
                List<WeightMeasurement>
              >,
              AsyncValue<List<WeightMeasurement>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
