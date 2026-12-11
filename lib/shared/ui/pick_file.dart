import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:health_force_mockup/core/errors/app_error.dart';
import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/shared/logging/app_log.dart';

/// Lets the user pick one file with one of the [extensions], e.g. `['zip']`,
/// and gives its contents; null when the user cancels.
///
/// If the picker cannot be opened or the file cannot be read, gives an
/// [Err]: the caller says so, while a cancel stays silent.
Future<Result<Uint8List?>> pickFile({required List<String> extensions}) async {
  try {
    final file = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: extensions,
    );
    return Ok(file == null ? null : await file.readAsBytes());
  } on Object catch (error, stackTrace) {
    final appError = UnexpectedError(cause: error, stackTrace: stackTrace);
    // The type only: the message may name the user's files.
    appLog.error(
      'Picking a file failed: ${error.runtimeType} → ${appError.runtimeType}',
      null,
      stackTrace,
    );
    return Err(appError);
  }
}
