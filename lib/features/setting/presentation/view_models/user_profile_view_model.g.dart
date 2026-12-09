// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The user's profile for the Profile screen, or null while there is none,
/// and its changes. Each change is stored at once.

@ProviderFor(UserProfileViewModel)
final userProfileViewModelProvider = UserProfileViewModelProvider._();

/// The user's profile for the Profile screen, or null while there is none,
/// and its changes. Each change is stored at once.
final class UserProfileViewModelProvider
    extends $StreamNotifierProvider<UserProfileViewModel, UserProfile?> {
  /// The user's profile for the Profile screen, or null while there is none,
  /// and its changes. Each change is stored at once.
  UserProfileViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userProfileViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userProfileViewModelHash();

  @$internal
  @override
  UserProfileViewModel create() => UserProfileViewModel();
}

String _$userProfileViewModelHash() =>
    r'847a8d2f5107e6308f10c03aa5bca88ef62940ac';

/// The user's profile for the Profile screen, or null while there is none,
/// and its changes. Each change is stored at once.

abstract class _$UserProfileViewModel extends $StreamNotifier<UserProfile?> {
  Stream<UserProfile?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<UserProfile?>, UserProfile?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<UserProfile?>, UserProfile?>,
              AsyncValue<UserProfile?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
