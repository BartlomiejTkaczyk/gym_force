// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'circumference_measurements_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Every circumference measured, oldest first, and the way to add some.

@ProviderFor(CircumferenceMeasurementsViewModel)
final circumferenceMeasurementsViewModelProvider =
    CircumferenceMeasurementsViewModelProvider._();

/// Every circumference measured, oldest first, and the way to add some.
final class CircumferenceMeasurementsViewModelProvider
    extends
        $StreamNotifierProvider<
          CircumferenceMeasurementsViewModel,
          List<CircumferenceMeasurement>
        > {
  /// Every circumference measured, oldest first, and the way to add some.
  CircumferenceMeasurementsViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'circumferenceMeasurementsViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$circumferenceMeasurementsViewModelHash();

  @$internal
  @override
  CircumferenceMeasurementsViewModel create() =>
      CircumferenceMeasurementsViewModel();
}

String _$circumferenceMeasurementsViewModelHash() =>
    r'21dbd958d1e770abe8401327f358217bf870f9bc';

/// Every circumference measured, oldest first, and the way to add some.

abstract class _$CircumferenceMeasurementsViewModel
    extends $StreamNotifier<List<CircumferenceMeasurement>> {
  Stream<List<CircumferenceMeasurement>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<CircumferenceMeasurement>>,
              List<CircumferenceMeasurement>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<CircumferenceMeasurement>>,
                List<CircumferenceMeasurement>
              >,
              AsyncValue<List<CircumferenceMeasurement>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
