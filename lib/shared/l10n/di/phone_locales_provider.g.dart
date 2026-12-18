// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'phone_locales_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The phone's languages, in its order of preference.
///
/// Changes when the user changes them in the phone's settings.

@ProviderFor(phoneLocales)
final phoneLocalesProvider = PhoneLocalesProvider._();

/// The phone's languages, in its order of preference.
///
/// Changes when the user changes them in the phone's settings.

final class PhoneLocalesProvider
    extends $FunctionalProvider<List<Locale>, List<Locale>, List<Locale>>
    with $Provider<List<Locale>> {
  /// The phone's languages, in its order of preference.
  ///
  /// Changes when the user changes them in the phone's settings.
  PhoneLocalesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'phoneLocalesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$phoneLocalesHash();

  @$internal
  @override
  $ProviderElement<List<Locale>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Locale> create(Ref ref) {
    return phoneLocales(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Locale> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Locale>>(value),
    );
  }
}

String _$phoneLocalesHash() => r'34d3eab0ed7b40db10b646b20da46d0066b21165';
