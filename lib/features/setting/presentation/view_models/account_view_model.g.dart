// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The account signed in, or null while signed out, with signing in and out.
///
/// In a build without a Supabase project there is no account: it stays
/// null and every action fails.

@ProviderFor(AccountViewModel)
final accountViewModelProvider = AccountViewModelProvider._();

/// The account signed in, or null while signed out, with signing in and out.
///
/// In a build without a Supabase project there is no account: it stays
/// null and every action fails.
final class AccountViewModelProvider
    extends $StreamNotifierProvider<AccountViewModel, Account?> {
  /// The account signed in, or null while signed out, with signing in and out.
  ///
  /// In a build without a Supabase project there is no account: it stays
  /// null and every action fails.
  AccountViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'accountViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$accountViewModelHash();

  @$internal
  @override
  AccountViewModel create() => AccountViewModel();
}

String _$accountViewModelHash() => r'754699025c91dc883eb2ecc3223d4531de50774b';

/// The account signed in, or null while signed out, with signing in and out.
///
/// In a build without a Supabase project there is no account: it stays
/// null and every action fails.

abstract class _$AccountViewModel extends $StreamNotifier<Account?> {
  Stream<Account?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Account?>, Account?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Account?>, Account?>,
              AsyncValue<Account?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
