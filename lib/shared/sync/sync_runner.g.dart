// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_runner.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Decides when the device exchanges its data with the account, and tells
/// how the exchange is going.
///
/// While the user is signed in, an exchange runs when the app starts or
/// comes back to the screen, a moment after the data changes here, and when
/// asked for. A failed one is tried again later, each time after a longer
/// wait. Signed out, or in a build without a Supabase project, nothing runs.
///
/// Bootstrap reads this provider once to start it.

@ProviderFor(SyncRunner)
final syncRunnerProvider = SyncRunnerProvider._();

/// Decides when the device exchanges its data with the account, and tells
/// how the exchange is going.
///
/// While the user is signed in, an exchange runs when the app starts or
/// comes back to the screen, a moment after the data changes here, and when
/// asked for. A failed one is tried again later, each time after a longer
/// wait. Signed out, or in a build without a Supabase project, nothing runs.
///
/// Bootstrap reads this provider once to start it.
final class SyncRunnerProvider
    extends $NotifierProvider<SyncRunner, SyncStatus> {
  /// Decides when the device exchanges its data with the account, and tells
  /// how the exchange is going.
  ///
  /// While the user is signed in, an exchange runs when the app starts or
  /// comes back to the screen, a moment after the data changes here, and when
  /// asked for. A failed one is tried again later, each time after a longer
  /// wait. Signed out, or in a build without a Supabase project, nothing runs.
  ///
  /// Bootstrap reads this provider once to start it.
  SyncRunnerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncRunnerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncRunnerHash();

  @$internal
  @override
  SyncRunner create() => SyncRunner();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SyncStatus value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SyncStatus>(value),
    );
  }
}

String _$syncRunnerHash() => r'409c8a014731d1f6ddd7630b96f9ce1eab0a7e09';

/// Decides when the device exchanges its data with the account, and tells
/// how the exchange is going.
///
/// While the user is signed in, an exchange runs when the app starts or
/// comes back to the screen, a moment after the data changes here, and when
/// asked for. A failed one is tried again later, each time after a longer
/// wait. Signed out, or in a build without a Supabase project, nothing runs.
///
/// Bootstrap reads this provider once to start it.

abstract class _$SyncRunner extends $Notifier<SyncStatus> {
  SyncStatus build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SyncStatus, SyncStatus>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SyncStatus, SyncStatus>,
              SyncStatus,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
