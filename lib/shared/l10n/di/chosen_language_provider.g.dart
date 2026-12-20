// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chosen_language_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The language the user chose; [LanguageChoice.system] until they choose.

@ProviderFor(ChosenLanguage)
final chosenLanguageProvider = ChosenLanguageProvider._();

/// The language the user chose; [LanguageChoice.system] until they choose.
final class ChosenLanguageProvider
    extends $NotifierProvider<ChosenLanguage, LanguageChoice> {
  /// The language the user chose; [LanguageChoice.system] until they choose.
  ChosenLanguageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chosenLanguageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chosenLanguageHash();

  @$internal
  @override
  ChosenLanguage create() => ChosenLanguage();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LanguageChoice value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LanguageChoice>(value),
    );
  }
}

String _$chosenLanguageHash() => r'35b8e25889f96f587e79acbfe2d1aaefc7a811f9';

/// The language the user chose; [LanguageChoice.system] until they choose.

abstract class _$ChosenLanguage extends $Notifier<LanguageChoice> {
  LanguageChoice build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LanguageChoice, LanguageChoice>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LanguageChoice, LanguageChoice>,
              LanguageChoice,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
