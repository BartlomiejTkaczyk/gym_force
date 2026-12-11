import 'dart:typed_data';

import 'package:crypto/crypto.dart';

/// What the log says of a stored picture in place of its bytes: its size and
/// the start of its SHA-256, e.g. "84213 bytes, sha256 3fa9c1d2e4b5a6c7".
///
/// Enough to tell two pictures apart and to check which one a row holds; the
/// picture itself never goes to the log.
String imageFingerprint(Uint8List image) {
  final hash = sha256.convert(image).toString();
  return '${image.lengthInBytes} bytes, sha256 ${hash.substring(0, 16)}';
}
