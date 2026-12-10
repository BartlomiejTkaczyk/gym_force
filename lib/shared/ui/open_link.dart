import 'package:url_launcher/url_launcher.dart';

/// Opens [url] outside the app: in the app it belongs to, e.g. YouTube, or
/// in the browser. False when it could not be opened.
Future<bool> openLink(String url) async {
  final uri = Uri.tryParse(url.trim());
  if (uri == null) return false;
  // A link typed without its scheme, e.g. "youtube.com/…".
  final withScheme = uri.hasScheme ? uri : Uri.parse('https://${url.trim()}');
  try {
    return await launchUrl(withScheme, mode: LaunchMode.externalApplication);
  } on Object {
    return false;
  }
}
