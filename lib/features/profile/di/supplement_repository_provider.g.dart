// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplement_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the supplements are kept.

@ProviderFor(supplementRepository)
final supplementRepositoryProvider = SupplementRepositoryProvider._();

/// Where the supplements are kept.

final class SupplementRepositoryProvider
    extends
        $FunctionalProvider<
          SupplementRepository,
          SupplementRepository,
          SupplementRepository
        >
    with $Provider<SupplementRepository> {
  /// Where the supplements are kept.
  SupplementRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'supplementRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$supplementRepositoryHash();

  @$internal
  @override
  $ProviderElement<SupplementRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SupplementRepository create(Ref ref) {
    return supplementRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SupplementRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SupplementRepository>(value),
    );
  }
}

String _$supplementRepositoryHash() =>
    r'5bdff496c66249858e8f1def96475c376bdcb306';
