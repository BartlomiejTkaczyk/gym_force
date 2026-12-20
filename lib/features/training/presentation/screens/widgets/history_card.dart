import 'package:gym_force/features/training/domain/entities/session_plan.dart';
import 'package:gym_force/features/training/domain/enums/set_rating.dart';
import 'package:gym_force/features/training/presentation/formatters/session_format.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/session_card_header.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/session_colors.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/glass_card.dart';
import 'package:material_ui/material_ui.dart';

/// "Poprzednie treningi": the last three times the exercise was done,
/// each set as kilograms × repetitions with a dot for how it felt.
/// Nothing for an exercise never done.
class HistoryCard extends StatelessWidget {
  const HistoryCard({super.key, required this.history});

  /// The latest first.
  final List<PastExercise> history;

  static const _shown = 3;

  @override
  Widget build(BuildContext context) {
    if (history.isEmpty) return const SizedBox.shrink();
    final locale = context.l10n.localeName;
    final times = history.take(_shown).toList();
    final setCount = times.first.sets.length;

    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SessionCardHeader(
            icon: Icons.history,
            title: context.l10n.trainingHistoryTitle,
            note: context.l10n.trainingHistoryUnits,
          ),
          const SizedBox(height: 8),
          DefaultTextStyle.merge(
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.ink,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
            child: Table(
              columnWidths: const {0: IntrinsicColumnWidth()},
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              border: const TableBorder(
                horizontalInside: BorderSide(color: Color(0x1A292B26)),
              ),
              children: [
                TableRow(
                  children: [
                    _HeadCell(
                      context.l10n.trainingHistoryDate,
                      alignEnd: false,
                    ),
                    for (var set = 0; set < setCount; set++)
                      _HeadCell(context.l10n.trainingSessionSet(set + 1)),
                  ],
                ),
                for (final time in times)
                  TableRow(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: Text(
                          formatShortDate(time.date, locale),
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ),
                      for (var set = 0; set < setCount; set++)
                        _ResultCell(
                          set < time.sets.length ? time.sets[set] : null,
                        ),
                    ],
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          ExcludeSemantics(
            child: Wrap(
              spacing: 12,
              runSpacing: 4,
              children: [
                for (final rating in SetRating.values)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 6,
                    children: [
                      RatingDot(rating),
                      Text(
                        ratingLabel(rating, context.l10n),
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: AppColors.inkMuted,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeadCell extends StatelessWidget {
  const _HeadCell(this.text, {this.alignEnd = true});

  final String text;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Text(
      text,
      textAlign: alignEnd ? TextAlign.end : TextAlign.start,
      style: const TextStyle(
        fontSize: 11.5,
        fontWeight: FontWeight.w500,
        color: AppColors.inkMuted,
      ),
    ),
  );
}

class _ResultCell extends StatelessWidget {
  const _ResultCell(this.set);

  /// Null when that time had fewer sets.
  final PastSet? set;

  @override
  Widget build(BuildContext context) {
    final set = this.set;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        spacing: 6,
        children: [
          Flexible(
            child: Text(
              set == null
                  ? '–'
                  : formatResult(
                      set.weightKg,
                      set.reps,
                      context.l10n.localeName,
                    ),
              textAlign: TextAlign.end,
            ),
          ),
          if (set?.rating case final rating?)
            Semantics(
              label: '(${ratingLabel(rating, context.l10n)})',
              child: RatingDot(rating),
            ),
        ],
      ),
    );
  }
}

/// A dot in the colour of how a set felt.
class RatingDot extends StatelessWidget {
  const RatingDot(this.rating, {super.key});

  final SetRating rating;

  @override
  Widget build(BuildContext context) => Container(
    width: 8,
    height: 8,
    decoration: BoxDecoration(
      color: SessionColors.ofRating(rating).mark,
      shape: BoxShape.circle,
    ),
  );
}
