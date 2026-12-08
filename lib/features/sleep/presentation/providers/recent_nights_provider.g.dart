// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recent_nights_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The nights of "Ostatnie 7 nocy", oldest first: the six before last
/// night, then last night.
///
/// The six earlier nights are fake until nights are stored.

@ProviderFor(recentNights)
final recentNightsProvider = RecentNightsProvider._();

/// The nights of "Ostatnie 7 nocy", oldest first: the six before last
/// night, then last night.
///
/// The six earlier nights are fake until nights are stored.

final class RecentNightsProvider
    extends $FunctionalProvider<List<Night>, List<Night>, List<Night>>
    with $Provider<List<Night>> {
  /// The nights of "Ostatnie 7 nocy", oldest first: the six before last
  /// night, then last night.
  ///
  /// The six earlier nights are fake until nights are stored.
  RecentNightsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recentNightsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recentNightsHash();

  @$internal
  @override
  $ProviderElement<List<Night>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Night> create(Ref ref) {
    return recentNights(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Night> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Night>>(value),
    );
  }
}

String _$recentNightsHash() => r'7bda5a45995a8bee752e4d758ba7ae86100f9eef';
