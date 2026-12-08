// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exercise_photo_image_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The picture of the photo [photoId]; null when there is none.
///
/// A photo's picture never changes (a swapped photo gets a new id), so it is
/// read once while shown.

@ProviderFor(exercisePhotoImage)
final exercisePhotoImageProvider = ExercisePhotoImageFamily._();

/// The picture of the photo [photoId]; null when there is none.
///
/// A photo's picture never changes (a swapped photo gets a new id), so it is
/// read once while shown.

final class ExercisePhotoImageProvider
    extends
        $FunctionalProvider<
          AsyncValue<Uint8List?>,
          Uint8List?,
          FutureOr<Uint8List?>
        >
    with $FutureModifier<Uint8List?>, $FutureProvider<Uint8List?> {
  /// The picture of the photo [photoId]; null when there is none.
  ///
  /// A photo's picture never changes (a swapped photo gets a new id), so it is
  /// read once while shown.
  ExercisePhotoImageProvider._({
    required ExercisePhotoImageFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'exercisePhotoImageProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$exercisePhotoImageHash();

  @override
  String toString() {
    return r'exercisePhotoImageProvider'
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
    return exercisePhotoImage(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ExercisePhotoImageProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$exercisePhotoImageHash() =>
    r'9c7c52a02482fdc6372592eae693167712e0f6f7';

/// The picture of the photo [photoId]; null when there is none.
///
/// A photo's picture never changes (a swapped photo gets a new id), so it is
/// read once while shown.

final class ExercisePhotoImageFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Uint8List?>, String> {
  ExercisePhotoImageFamily._()
    : super(
        retry: null,
        name: r'exercisePhotoImageProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The picture of the photo [photoId]; null when there is none.
  ///
  /// A photo's picture never changes (a swapped photo gets a new id), so it is
  /// read once while shown.

  ExercisePhotoImageProvider call(String photoId) =>
      ExercisePhotoImageProvider._(argument: photoId, from: this);

  @override
  String toString() => r'exercisePhotoImageProvider';
}
