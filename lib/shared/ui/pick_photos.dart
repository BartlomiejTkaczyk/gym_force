import 'dart:typed_data';

import 'package:health_force_mockup/core/errors/app_error.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/shared/logging/app_log.dart';
import 'package:image_picker/image_picker.dart';

/// Lets the user pick up to [limit] photos from the gallery. Each comes back
/// at most 1280 px on its longer side; none when the user cancels.
///
/// If the gallery cannot be opened or a picked photo cannot be read, gives
/// an [Err]: the caller says so, while a cancel stays silent.
Future<Result<List<Uint8List>>> pickPhotos({required int limit}) async {
  assert(limit >= 1, 'Ask for one photo at least.');
  try {
    final files = await ImagePicker().pickMultiImage(
      maxWidth: 1280,
      maxHeight: 1280,
      imageQuality: 80,
      limit: limit,
      // Full metadata would ask for access to the whole photo library on iOS.
      requestFullMetadata: false,
    );
    // Some platforms let the user pick more than the limit.
    return Ok([for (final file in files.take(limit)) await file.readAsBytes()]);
  } on Object catch (error, stackTrace) {
    final appError = UnexpectedError(cause: error, stackTrace: stackTrace);
    // The type only: the message may name the user's files.
    appLog.error(
      'Picking photos failed: ${error.runtimeType} → ${appError.runtimeType}',
      null,
      stackTrace,
    );
    return Err(appError);
  }
}
