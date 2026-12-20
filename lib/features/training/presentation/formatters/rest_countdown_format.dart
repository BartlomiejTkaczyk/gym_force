import 'dart:math';

import 'package:gym_force/features/training/domain/entities/rest_countdown_texts.dart';
import 'package:gym_force/shared/l10n/l10n.dart';

/// The texts of the countdown of a rest before the set [nextSet], of
/// [setCount], of [exercise], in the language of [l10n].
RestCountdownTexts restCountdownTexts(
  AppLocalizations l10n, {
  required String exercise,
  required int nextSet,
  required int setCount,
}) {
  // The track has a stop for the next set even past the plan's sets.
  final count = max(setCount, nextSet);
  return RestCountdownTexts(
    title: l10n.trainingCountdownTitle(exercise),
    overTitle: l10n.trainingCountdownOver,
    now: l10n.trainingCountdownNow,
    next: l10n.trainingCountdownNext,
    nextSet: l10n.trainingCountdownSet(nextSet),
    setNow: l10n.trainingCountdownSetNow(nextSet),
    skip: l10n.trainingRestSkip,
    trackLabel: l10n.trainingCountdownTrackLabel(nextSet, count),
    trackOverLabel: l10n.trainingCountdownTrackOverLabel(nextSet, count),
  );
}
