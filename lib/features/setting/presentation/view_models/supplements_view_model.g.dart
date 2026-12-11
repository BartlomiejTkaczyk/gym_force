// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplements_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The list of supplements and its changes. Each change is shown at once and
/// stored in turn; see [ChangeQueue].

@ProviderFor(SupplementsViewModel)
final supplementsViewModelProvider = SupplementsViewModelProvider._();

/// The list of supplements and its changes. Each change is shown at once and
/// stored in turn; see [ChangeQueue].
final class SupplementsViewModelProvider
    extends $StreamNotifierProvider<SupplementsViewModel, List<Supplement>> {
  /// The list of supplements and its changes. Each change is shown at once and
  /// stored in turn; see [ChangeQueue].
  SupplementsViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'supplementsViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$supplementsViewModelHash();

  @$internal
  @override
  SupplementsViewModel create() => SupplementsViewModel();
}

String _$supplementsViewModelHash() =>
    r'8dc3f0eb3547f5816ced75b39220016db96c0c81';

/// The list of supplements and its changes. Each change is shown at once and
/// stored in turn; see [ChangeQueue].

abstract class _$SupplementsViewModel
    extends $StreamNotifier<List<Supplement>> {
  Stream<List<Supplement>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<Supplement>>, List<Supplement>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Supplement>>, List<Supplement>>,
              AsyncValue<List<Supplement>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
