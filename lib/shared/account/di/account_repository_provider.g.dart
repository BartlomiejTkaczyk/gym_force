// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the user signs in; null in a build without a Supabase project,
/// which has no account.

@ProviderFor(accountRepository)
final accountRepositoryProvider = AccountRepositoryProvider._();

/// Where the user signs in; null in a build without a Supabase project,
/// which has no account.

final class AccountRepositoryProvider
    extends
        $FunctionalProvider<
          AccountRepository?,
          AccountRepository?,
          AccountRepository?
        >
    with $Provider<AccountRepository?> {
  /// Where the user signs in; null in a build without a Supabase project,
  /// which has no account.
  AccountRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'accountRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$accountRepositoryHash();

  @$internal
  @override
  $ProviderElement<AccountRepository?> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AccountRepository? create(Ref ref) {
    return accountRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AccountRepository? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AccountRepository?>(value),
    );
  }
}

String _$accountRepositoryHash() => r'ca0208bb6e7e05d9e92bebbe55efd0507c35ea8c';
