// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_router.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Every screen has its own path, so it can be opened from the browser's
/// address bar during development.
///
/// Home has a path per selected Area (`/home/<areaId>`); plain `/home`
/// selects the first one. Both routes build the same page, so selecting an
/// Area changes the path but keeps the screen.

@ProviderFor(appRouter)
final appRouterProvider = AppRouterProvider._();

/// Every screen has its own path, so it can be opened from the browser's
/// address bar during development.
///
/// Home has a path per selected Area (`/home/<areaId>`); plain `/home`
/// selects the first one. Both routes build the same page, so selecting an
/// Area changes the path but keeps the screen.

final class AppRouterProvider
    extends $FunctionalProvider<GoRouter, GoRouter, GoRouter>
    with $Provider<GoRouter> {
  /// Every screen has its own path, so it can be opened from the browser's
  /// address bar during development.
  ///
  /// Home has a path per selected Area (`/home/<areaId>`); plain `/home`
  /// selects the first one. Both routes build the same page, so selecting an
  /// Area changes the path but keeps the screen.
  AppRouterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appRouterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appRouterHash();

  @$internal
  @override
  $ProviderElement<GoRouter> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GoRouter create(Ref ref) {
    return appRouter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoRouter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoRouter>(value),
    );
  }
}

String _$appRouterHash() => r'd9802a3e211f9188853df72a86b6cc2993c07b80';
