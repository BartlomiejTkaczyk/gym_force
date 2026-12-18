// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rest_countdown_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Counts a rest down outside the app: on the Lock Screen and in the
/// Dynamic Island.

@ProviderFor(restCountdown)
final restCountdownProvider = RestCountdownProvider._();

/// Counts a rest down outside the app: on the Lock Screen and in the
/// Dynamic Island.

final class RestCountdownProvider
    extends $FunctionalProvider<RestCountdown, RestCountdown, RestCountdown>
    with $Provider<RestCountdown> {
  /// Counts a rest down outside the app: on the Lock Screen and in the
  /// Dynamic Island.
  RestCountdownProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'restCountdownProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$restCountdownHash();

  @$internal
  @override
  $ProviderElement<RestCountdown> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RestCountdown create(Ref ref) {
    return restCountdown(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RestCountdown value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RestCountdown>(value),
    );
  }
}

String _$restCountdownHash() => r'487e11d1e4b122d91cca9f16f0c9fb066598a3a5';
