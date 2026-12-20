import 'package:freezed_annotation/freezed_annotation.dart';

part 'rest_countdown_texts.freezed.dart';

/// The texts of a rest's countdown outside the app, in the app's language.
/// The system draws the countdown by itself, also once the rest is over and
/// the app asleep, so it gets every text ready beforehand.
@freezed
abstract class RestCountdownTexts with _$RestCountdownTexts {
  const factory RestCountdownTexts({
    /// While the rest goes on, e.g. "Przerwa · Suwnica".
    required String title,

    /// Once the rest is over, e.g. "Koniec przerwy".
    required String overTitle,

    /// In place of the time left once the rest is over, e.g. "Teraz".
    required String now,

    /// Above [nextSet], e.g. "Dalej".
    required String next,

    /// The set after the rest, e.g. "Seria 2".
    required String nextSet,

    /// The set to do once the rest is over, e.g. "Czas na serię 2".
    required String setNow,

    /// The button that ends the rest, e.g. "Pomiń".
    required String skip,

    /// What VoiceOver says for the track of sets while the rest goes on,
    /// e.g. "Przerwa przed serią 2 z 3".
    required String trackLabel,

    /// What VoiceOver says for the track once the rest is over, e.g.
    /// "Czas na serię 2 z 3".
    required String trackOverLabel,
  }) = _RestCountdownTexts;
}
