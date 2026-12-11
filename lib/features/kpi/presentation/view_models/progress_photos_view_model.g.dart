// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress_photos_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Every body photo without its picture, oldest day first, and the ways to
/// add and remove photos.

@ProviderFor(ProgressPhotosViewModel)
final progressPhotosViewModelProvider = ProgressPhotosViewModelProvider._();

/// Every body photo without its picture, oldest day first, and the ways to
/// add and remove photos.
final class ProgressPhotosViewModelProvider
    extends
        $StreamNotifierProvider<ProgressPhotosViewModel, List<ProgressPhoto>> {
  /// Every body photo without its picture, oldest day first, and the ways to
  /// add and remove photos.
  ProgressPhotosViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'progressPhotosViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$progressPhotosViewModelHash();

  @$internal
  @override
  ProgressPhotosViewModel create() => ProgressPhotosViewModel();
}

String _$progressPhotosViewModelHash() =>
    r'c4ed01767bde0864d9747d38eee24c9012e0f756';

/// Every body photo without its picture, oldest day first, and the ways to
/// add and remove photos.

abstract class _$ProgressPhotosViewModel
    extends $StreamNotifier<List<ProgressPhoto>> {
  Stream<List<ProgressPhoto>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<ProgressPhoto>>, List<ProgressPhoto>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<ProgressPhoto>>, List<ProgressPhoto>>,
              AsyncValue<List<ProgressPhoto>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
