// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress_photo_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the body photos are kept.

@ProviderFor(progressPhotoRepository)
final progressPhotoRepositoryProvider = ProgressPhotoRepositoryProvider._();

/// Where the body photos are kept.

final class ProgressPhotoRepositoryProvider
    extends
        $FunctionalProvider<
          ProgressPhotoRepository,
          ProgressPhotoRepository,
          ProgressPhotoRepository
        >
    with $Provider<ProgressPhotoRepository> {
  /// Where the body photos are kept.
  ProgressPhotoRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'progressPhotoRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$progressPhotoRepositoryHash();

  @$internal
  @override
  $ProviderElement<ProgressPhotoRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ProgressPhotoRepository create(Ref ref) {
    return progressPhotoRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProgressPhotoRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProgressPhotoRepository>(value),
    );
  }
}

String _$progressPhotoRepositoryHash() =>
    r'4205f0ca0cdb2626c7d11694a35e5d2f1cbab779';
