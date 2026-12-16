// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'night_ended_on_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The night that belongs to [date] ([Night.dayOf]), the one that counts for
/// that day.

@ProviderFor(nightEndedOn)
final nightEndedOnProvider = NightEndedOnFamily._();

/// The night that belongs to [date] ([Night.dayOf]), the one that counts for
/// that day.

final class NightEndedOnProvider
    extends $FunctionalProvider<AsyncValue<Night?>, Night?, Stream<Night?>>
    with $FutureModifier<Night?>, $StreamProvider<Night?> {
  /// The night that belongs to [date] ([Night.dayOf]), the one that counts for
  /// that day.
  NightEndedOnProvider._({
    required NightEndedOnFamily super.from,
    required DateTime super.argument,
  }) : super(
         retry: null,
         name: r'nightEndedOnProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$nightEndedOnHash();

  @override
  String toString() {
    return r'nightEndedOnProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Night?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Night?> create(Ref ref) {
    final argument = this.argument as DateTime;
    return nightEndedOn(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is NightEndedOnProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$nightEndedOnHash() => r'9d52174f6a4359d8d487efb7011682f8645bf1e0';

/// The night that belongs to [date] ([Night.dayOf]), the one that counts for
/// that day.

final class NightEndedOnFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Night?>, DateTime> {
  NightEndedOnFamily._()
    : super(
        retry: null,
        name: r'nightEndedOnProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The night that belongs to [date] ([Night.dayOf]), the one that counts for
  /// that day.

  NightEndedOnProvider call(DateTime date) =>
      NightEndedOnProvider._(argument: date, from: this);

  @override
  String toString() => r'nightEndedOnProvider';
}
