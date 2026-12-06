// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_areas_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// All Areas, in Home order. `app/` overrides it with the list of Areas.

@ProviderFor(dayAreas)
final dayAreasProvider = DayAreasProvider._();

/// All Areas, in Home order. `app/` overrides it with the list of Areas.

final class DayAreasProvider
    extends $FunctionalProvider<List<DayArea>, List<DayArea>, List<DayArea>>
    with $Provider<List<DayArea>> {
  /// All Areas, in Home order. `app/` overrides it with the list of Areas.
  DayAreasProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dayAreasProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dayAreasHash();

  @$internal
  @override
  $ProviderElement<List<DayArea>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<DayArea> create(Ref ref) {
    return dayAreas(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<DayArea> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<DayArea>>(value),
    );
  }
}

String _$dayAreasHash() => r'cd6f1588dac0861440777c36ac30e72b4bca22b7';
