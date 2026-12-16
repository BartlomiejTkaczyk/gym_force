// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rest_chime_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Tells the user in the app that a rest has ended.

@ProviderFor(restChime)
final restChimeProvider = RestChimeProvider._();

/// Tells the user in the app that a rest has ended.

final class RestChimeProvider
    extends $FunctionalProvider<RestChime, RestChime, RestChime>
    with $Provider<RestChime> {
  /// Tells the user in the app that a rest has ended.
  RestChimeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'restChimeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$restChimeHash();

  @$internal
  @override
  $ProviderElement<RestChime> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RestChime create(Ref ref) {
    return restChime(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RestChime value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RestChime>(value),
    );
  }
}

String _$restChimeHash() => r'426a98d29d516ef1e3fd42391aea00572dc34987';
