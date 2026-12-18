import 'package:gym_force/features/training/domain/enums/set_rating.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/rating_icon.dart';
import 'package:gym_force/features/training/presentation/screens/widgets/session_colors.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// How a set felt: three coloured icons; the chosen one grows and shows
/// its name too.
class RatingPicker extends StatelessWidget {
  const RatingPicker({
    super.key,
    required this.setLabel,
    required this.value,
    required this.onChanged,
  });

  /// E.g. "Seria 1", for what the choice is read out as.
  final String setLabel;

  /// Null until one is chosen.
  final SetRating? value;
  final ValueChanged<SetRating> onChanged;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final duration = reduceMotion
        ? Duration.zero
        : const Duration(milliseconds: 300);

    return Semantics(
      container: true,
      label: context.l10n.trainingRatingPrompt(setLabel),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          for (final rating in SetRating.values)
            _Choice(
              rating: rating,
              chosen: rating == value,
              duration: duration,
              onTap: () => onChanged(rating),
            ),
        ],
      ),
    );
  }
}

class _Choice extends StatelessWidget {
  const _Choice({
    required this.rating,
    required this.chosen,
    required this.duration,
    required this.onTap,
  });

  final SetRating rating;
  final bool chosen;
  final Duration duration;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = SessionColors.ofRating(rating);

    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: chosen,
      label: ratingLabel(rating, context.l10n),
      // Leaving out what is below takes its tap away from screen readers too.
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedScale(
          scale: chosen ? 1.05 : 1,
          duration: duration,
          child: AnimatedContainer(
            duration: duration,
            curve: Curves.easeOut,
            height: 30,
            padding: const EdgeInsets.symmetric(horizontal: 7),
            decoration: BoxDecoration(
              color: chosen ? colors.light : const Color(0xB3FFFFFF),
              borderRadius: const BorderRadius.all(Radius.circular(99)),
              border: Border.all(
                color: chosen
                    ? colors.mark.withValues(alpha: 0.5)
                    : const Color(0x1A292B26),
              ),
              boxShadow: chosen
                  ? const [
                      BoxShadow(
                        color: Color(0x0D000000),
                        offset: Offset(0, 1),
                        blurRadius: 2,
                      ),
                    ]
                  : const [],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                RatingIcon(rating, color: chosen ? colors.ink : colors.mark),
                AnimatedSize(
                  duration: duration,
                  curve: Curves.easeOut,
                  child: chosen
                      ? Padding(
                          padding: const EdgeInsets.only(left: 4),
                          child: Text(
                            ratingLabel(rating, context.l10n),
                            maxLines: 1,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: colors.ink,
                            ),
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
