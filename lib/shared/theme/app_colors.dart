import 'dart:ui';

/// Colours used across the app: cards on warm paper, with terracotta and
/// apricot as the brand and sage beside them.
abstract final class AppColors {
  /// Text.
  static const ink = Color(0xFF292B26);
  static const inkMuted = Color(0xFF66695F);
  static const inkSubtle = Color(0xFF707368);

  /// Brand: terracotta and apricot.
  static const brand100 = Color(0xFFF8E9DA);
  static const brand200 = Color(0xFFFFDAB7);
  static const brand300 = Color(0xFFFFC499);
  static const brand400 = Color(0xFFF5A46F);
  static const brand600 = Color(0xFFAC5026);
  static const brand700 = Color(0xFF914320);

  /// Sage, the second accent: a soft fill and the text on it.
  static const sageLight = Color(0xFFE2EADD);
  static const sageInk = Color(0xFF48604A);

  /// Gold: what was done beyond the plan, such as an extra training.
  static const gold = Color(0xFFF2C14E);

  /// Dark accent surfaces.
  static const night900 = Color(0xFF30332C);

  /// Cards and dialogs, and the thin edge around them.
  static const surface = Color(0xFFFFFEFA);
  static const rule = Color(0xFFDEDFD6);

  /// Removing something for good.
  static const danger = Color(0xFFB3614C);
  static const dangerInk = Color(0xFF873E2F);

  /// App background.
  static const mist = Color(0xFFF6F5F1);
}
