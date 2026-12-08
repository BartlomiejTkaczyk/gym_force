// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_status_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The status of Jedzenie on [date], by the rule in `FoodDay.statusAt`.
///
/// It follows every change in the Tiles. Today it is also checked again
/// when the next supplement's reminder time comes, and when the app comes
/// back to the screen; a new day turns today into a past day.

@ProviderFor(foodStatus)
final foodStatusProvider = FoodStatusFamily._();

/// The status of Jedzenie on [date], by the rule in `FoodDay.statusAt`.
///
/// It follows every change in the Tiles. Today it is also checked again
/// when the next supplement's reminder time comes, and when the app comes
/// back to the screen; a new day turns today into a past day.

final class FoodStatusProvider
    extends
        $FunctionalProvider<
          AsyncValue<DayAreaStatus>,
          AsyncValue<DayAreaStatus>,
          AsyncValue<DayAreaStatus>
        >
    with $Provider<AsyncValue<DayAreaStatus>> {
  /// The status of Jedzenie on [date], by the rule in `FoodDay.statusAt`.
  ///
  /// It follows every change in the Tiles. Today it is also checked again
  /// when the next supplement's reminder time comes, and when the app comes
  /// back to the screen; a new day turns today into a past day.
  FoodStatusProvider._({
    required FoodStatusFamily super.from,
    required DateTime super.argument,
  }) : super(
         retry: null,
         name: r'foodStatusProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$foodStatusHash();

  @override
  String toString() {
    return r'foodStatusProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<AsyncValue<DayAreaStatus>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AsyncValue<DayAreaStatus> create(Ref ref) {
    final argument = this.argument as DateTime;
    return foodStatus(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<DayAreaStatus> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<DayAreaStatus>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is FoodStatusProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$foodStatusHash() => r'30c7b5b855a0b6f665e889be95b6c26fbdc52dbc';

/// The status of Jedzenie on [date], by the rule in `FoodDay.statusAt`.
///
/// It follows every change in the Tiles. Today it is also checked again
/// when the next supplement's reminder time comes, and when the app comes
/// back to the screen; a new day turns today into a past day.

final class FoodStatusFamily extends $Family
    with $FunctionalFamilyOverride<AsyncValue<DayAreaStatus>, DateTime> {
  FoodStatusFamily._()
    : super(
        retry: null,
        name: r'foodStatusProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The status of Jedzenie on [date], by the rule in `FoodDay.statusAt`.
  ///
  /// It follows every change in the Tiles. Today it is also checked again
  /// when the next supplement's reminder time comes, and when the app comes
  /// back to the screen; a new day turns today into a past day.

  FoodStatusProvider call(DateTime date) =>
      FoodStatusProvider._(argument: date, from: this);

  @override
  String toString() => r'foodStatusProvider';
}
