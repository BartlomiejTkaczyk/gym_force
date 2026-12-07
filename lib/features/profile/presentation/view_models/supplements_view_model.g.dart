// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplements_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The list of supplements and its changes. Each change is stored at once.

@ProviderFor(SupplementsViewModel)
final supplementsViewModelProvider = SupplementsViewModelProvider._();

/// The list of supplements and its changes. Each change is stored at once.
final class SupplementsViewModelProvider
    extends $StreamNotifierProvider<SupplementsViewModel, List<Supplement>> {
  /// The list of supplements and its changes. Each change is stored at once.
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
    r'a0fe217f9bdd84e8c6bfd4b065d229d99f701164';

/// The list of supplements and its changes. Each change is stored at once.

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
