// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rest_reminder_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Notifies the user that a rest has ended while the app is away.

@ProviderFor(restReminder)
final restReminderProvider = RestReminderProvider._();

/// Notifies the user that a rest has ended while the app is away.

final class RestReminderProvider
    extends $FunctionalProvider<RestReminder, RestReminder, RestReminder>
    with $Provider<RestReminder> {
  /// Notifies the user that a rest has ended while the app is away.
  RestReminderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'restReminderProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$restReminderHash();

  @$internal
  @override
  $ProviderElement<RestReminder> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RestReminder create(Ref ref) {
    return restReminder(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RestReminder value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RestReminder>(value),
    );
  }
}

String _$restReminderHash() => r'44b5d10ce5519c7a51495e0cd8440091a2102805';
