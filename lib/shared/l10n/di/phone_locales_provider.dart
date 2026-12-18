import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'phone_locales_provider.g.dart';

/// The phone's languages, in its order of preference.
///
/// Changes when the user changes them in the phone's settings.
@Riverpod(keepAlive: true)
List<Locale> phoneLocales(Ref ref) {
  final binding = WidgetsBinding.instance;
  final observer = _LocalesObserver(ref.invalidateSelf);
  binding.addObserver(observer);
  ref.onDispose(() => binding.removeObserver(observer));

  return binding.platformDispatcher.locales;
}

class _LocalesObserver with WidgetsBindingObserver {
  _LocalesObserver(this._onChange);

  final VoidCallback _onChange;

  @override
  void didChangeLocales(List<Locale>? locales) => _onChange();
}
