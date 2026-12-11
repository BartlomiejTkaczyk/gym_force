import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// The picture in [bytes], decoded no larger than needed to fill a box of
/// [width] × [height] physical pixels with [BoxFit.cover].
///
/// The side that decides the cover fills the box and the other one runs
/// past it; the aspect ratio stays. A picture smaller than that is decoded
/// as it is, never made larger. [ResizeImage] cannot do this: its sizes
/// either stretch the picture or fit it inside the box.
@immutable
class CoverSizedMemoryImage extends ImageProvider<CoverSizedMemoryImage> {
  const CoverSizedMemoryImage(
    this.bytes, {
    required this.width,
    required this.height,
  }) : assert(width > 0 && height > 0, 'The box must not be empty.');

  final Uint8List bytes;
  final int width;
  final int height;

  @override
  Future<CoverSizedMemoryImage> obtainKey(ImageConfiguration configuration) =>
      SynchronousFuture(this);

  @override
  ImageStreamCompleter loadImage(
    CoverSizedMemoryImage key,
    ImageDecoderCallback decode,
  ) => MultiFrameImageStreamCompleter(
    codec: _decode(key, decode),
    scale: 1,
    debugLabel: 'CoverSizedMemoryImage(${key.width}×${key.height})',
  );

  static Future<ui.Codec> _decode(
    CoverSizedMemoryImage key,
    ImageDecoderCallback decode,
  ) async {
    final buffer = await ui.ImmutableBuffer.fromUint8List(key.bytes);
    return decode(
      buffer,
      getTargetSize: (intrinsicWidth, intrinsicHeight) {
        final scale = math.max(
          key.width / intrinsicWidth,
          key.height / intrinsicHeight,
        );
        if (scale >= 1) {
          return ui.TargetImageSize(
            width: intrinsicWidth,
            height: intrinsicHeight,
          );
        }
        return ui.TargetImageSize(
          width: (intrinsicWidth * scale).ceil(),
          height: (intrinsicHeight * scale).ceil(),
        );
      },
    );
  }

  // The same bytes object, as for MemoryImage: comparing the contents would
  // cost as much as reading them.
  @override
  bool operator ==(Object other) =>
      other is CoverSizedMemoryImage &&
      identical(other.bytes, bytes) &&
      other.width == width &&
      other.height == height;

  @override
  int get hashCode => Object.hash(identityHashCode(bytes), width, height);
}
