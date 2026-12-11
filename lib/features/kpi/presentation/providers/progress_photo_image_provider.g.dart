// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress_photo_image_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The picture of the body photo [photoId]; null when there is none.
///
/// A photo's picture never changes, so it is read once while shown.

@ProviderFor(progressPhotoImage)
final progressPhotoImageProvider = ProgressPhotoImageFamily._();

/// The picture of the body photo [photoId]; null when there is none.
///
/// A photo's picture never changes, so it is read once while shown.

final class ProgressPhotoImageProvider
    extends
        $FunctionalProvider<
          AsyncValue<Uint8List?>,
          Uint8List?,
          FutureOr<Uint8List?>
        >
    with $FutureModifier<Uint8List?>, $FutureProvider<Uint8List?> {
  /// The picture of the body photo [photoId]; null when there is none.
  ///
  /// A photo's picture never changes, so it is read once while shown.
  ProgressPhotoImageProvider._({
    required ProgressPhotoImageFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'progressPhotoImageProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$progressPhotoImageHash();

  @override
  String toString() {
    return r'progressPhotoImageProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Uint8List?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Uint8List?> create(Ref ref) {
    final argument = this.argument as String;
    return progressPhotoImage(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ProgressPhotoImageProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$progressPhotoImageHash() =>
    r'69063e8a6ee674aed0127786dbf5d4318d063f6d';

/// The picture of the body photo [photoId]; null when there is none.
///
/// A photo's picture never changes, so it is read once while shown.

final class ProgressPhotoImageFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Uint8List?>, String> {
  ProgressPhotoImageFamily._()
    : super(
        retry: null,
        name: r'progressPhotoImageProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The picture of the body photo [photoId]; null when there is none.
  ///
  /// A photo's picture never changes, so it is read once while shown.

  ProgressPhotoImageProvider call(String photoId) =>
      ProgressPhotoImageProvider._(argument: photoId, from: this);

  @override
  String toString() => r'progressPhotoImageProvider';
}
