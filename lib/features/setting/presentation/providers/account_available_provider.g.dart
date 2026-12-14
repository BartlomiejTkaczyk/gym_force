// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_available_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether this build can sign in to an account. One made without a
/// Supabase project cannot, and shows nothing about accounts.

@ProviderFor(accountAvailable)
final accountAvailableProvider = AccountAvailableProvider._();

/// Whether this build can sign in to an account. One made without a
/// Supabase project cannot, and shows nothing about accounts.

final class AccountAvailableProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether this build can sign in to an account. One made without a
  /// Supabase project cannot, and shows nothing about accounts.
  AccountAvailableProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'accountAvailableProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$accountAvailableHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return accountAvailable(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$accountAvailableHash() => r'4a34ea17f63265e98945ceba6b4cab6edaf72d72';
