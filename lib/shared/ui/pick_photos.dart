import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';

/// Lets the user pick up to [limit] photos from the gallery. Each comes back
/// at most 1280 px on its longer side; none when the user cancels.
Future<List<Uint8List>> pickPhotos({required int limit}) async {
  assert(limit >= 1, 'Ask for one photo at least.');
  final files = await ImagePicker().pickMultiImage(
    maxWidth: 1280,
    maxHeight: 1280,
    imageQuality: 80,
    limit: limit,
    // Full metadata would ask for access to the whole photo library on iOS.
    requestFullMetadata: false,
  );
  // Some platforms let the user pick more than the limit.
  return [for (final file in files.take(limit)) await file.readAsBytes()];
}
