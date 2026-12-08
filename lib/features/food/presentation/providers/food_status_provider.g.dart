// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_status_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The status of Jedzenie on [date].
///
/// The status rule does not exist yet, so every day has nothing to do.

@ProviderFor(foodStatus)
final foodStatusProvider = FoodStatusFamily._();

/// The status of Jedzenie on [date].
///
/// The status rule does not exist yet, so every day has nothing to do.

final class FoodStatusProvider
    extends
        $FunctionalProvider<
          AsyncValue<DayAreaStatus>,
          DayAreaStatus,
          FutureOr<DayAreaStatus>
        >
    with $FutureModifier<DayAreaStatus>, $FutureProvider<DayAreaStatus> {
  /// The status of Jedzenie on [date].
  ///
  /// The status rule does not exist yet, so every day has nothing to do.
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
  $FutureProviderElement<DayAreaStatus> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<DayAreaStatus> create(Ref ref) {
    final argument = this.argument as DateTime;
    return foodStatus(ref, argument);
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

String _$foodStatusHash() => r'870a68de60895874b2f0fc79c50d0cf2026fc831';

/// The status of Jedzenie on [date].
///
/// The status rule does not exist yet, so every day has nothing to do.

final class FoodStatusFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<DayAreaStatus>, DateTime> {
  FoodStatusFamily._()
    : super(
        retry: null,
        name: r'foodStatusProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The status of Jedzenie on [date].
  ///
  /// The status rule does not exist yet, so every day has nothing to do.

  FoodStatusProvider call(DateTime date) =>
      FoodStatusProvider._(argument: date, from: this);

  @override
  String toString() => r'foodStatusProvider';
}
