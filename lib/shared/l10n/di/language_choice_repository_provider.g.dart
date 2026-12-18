// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'language_choice_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the user's choice of language is kept.

@ProviderFor(languageChoiceRepository)
final languageChoiceRepositoryProvider = LanguageChoiceRepositoryProvider._();

/// Where the user's choice of language is kept.

final class LanguageChoiceRepositoryProvider
    extends
        $FunctionalProvider<
          LanguageChoiceRepository,
          LanguageChoiceRepository,
          LanguageChoiceRepository
        >
    with $Provider<LanguageChoiceRepository> {
  /// Where the user's choice of language is kept.
  LanguageChoiceRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'languageChoiceRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$languageChoiceRepositoryHash();

  @$internal
  @override
  $ProviderElement<LanguageChoiceRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LanguageChoiceRepository create(Ref ref) {
    return languageChoiceRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LanguageChoiceRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LanguageChoiceRepository>(value),
    );
  }
}

String _$languageChoiceRepositoryHash() =>
    r'7c0a4f076a497cdc71c05986cf65c9ec562fd405';
