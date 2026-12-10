// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_photo_image_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The picture of the photo [photoId]; null when there is none.
///
/// A photo's picture never changes (a swapped photo gets a new id), so it is
/// read once while shown.

@ProviderFor(sessionPhotoImage)
final sessionPhotoImageProvider = SessionPhotoImageFamily._();

/// The picture of the photo [photoId]; null when there is none.
///
/// A photo's picture never changes (a swapped photo gets a new id), so it is
/// read once while shown.

final class SessionPhotoImageProvider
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
  SessionPhotoImageProvider._({
    required SessionPhotoImageFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'sessionPhotoImageProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$sessionPhotoImageHash();

  @override
  String toString() {
    return r'sessionPhotoImageProvider'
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
    return sessionPhotoImage(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SessionPhotoImageProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$sessionPhotoImageHash() => r'cec0fe2991b085081842fb5ab874ed479681ea92';

/// The picture of the photo [photoId]; null when there is none.
///
/// A photo's picture never changes (a swapped photo gets a new id), so it is
/// read once while shown.

final class SessionPhotoImageFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Uint8List?>, String> {
  SessionPhotoImageFamily._()
    : super(
        retry: null,
        name: r'sessionPhotoImageProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The picture of the photo [photoId]; null when there is none.
  ///
  /// A photo's picture never changes (a swapped photo gets a new id), so it is
  /// read once while shown.

  SessionPhotoImageProvider call(String photoId) =>
      SessionPhotoImageProvider._(argument: photoId, from: this);

  @override
  String toString() => r'sessionPhotoImageProvider';
}
