import 'package:flutter/widgets.dart';
import 'package:gym_force/features/sleep/domain/enums/sleep_rating.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/night_sky.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/sky_icons.dart';
import 'package:gym_force/features/sleep/presentation/tiles/night_tile/sky_parts.dart';
import 'package:gym_force/shared/l10n/l10n.dart';

/// "How did you sleep?" over three small moons: bad, normal, good. The
/// answer takes its pebble's colour: red like a missed Area, pearl grey
/// like one with nothing to do, green like one that is done. A tap on the
/// answer takes it back.
class NightRating extends StatelessWidget {
  const NightRating({
    super.key,
    required this.value,
    required this.ink,
    required this.onChanged,
  });

  final SleepRating? value;
  final SkyInk ink;

  /// Called with the answer tapped, or null when it was the answer already.
  final ValueChanged<SleepRating?> onChanged;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    label: context.l10n.sleepNightTileRatingQuestion,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ExcludeSemantics(
          child: Text(
            context.l10n.sleepNightTileRatingQuestion,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: ink.soft,
              shadows: ink.textHalo,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 10,
          children: [
            for (final rating in SleepRating.values)
              _Answer(
                rating: rating,
                checked: value == rating,
                ink: ink,
                onTap: () => onChanged(value == rating ? null : rating),
              ),
          ],
        ),
      ],
    ),
  );
}

class _Answer extends StatelessWidget {
  const _Answer({
    required this.rating,
    required this.checked,
    required this.ink,
    required this.onTap,
  });

  final SleepRating rating;
  final bool checked;
  final SkyInk ink;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (label, mark, fill, on) = switch (rating) {
      SleepRating.bad => (l10n.sleepRatingBad, MoonMark.minus, SkyColors.missedLight, SkyColors.missedDark),
      SleepRating.normal => (l10n.sleepRatingNormal, MoonMark.none, SkyColors.noneLight, SkyColors.noneDark),
      SleepRating.good => (l10n.sleepRatingGood, MoonMark.plus, SkyColors.doneLight, SkyColors.doneDark),
    };
    return Semantics(
      button: true,
      inMutuallyExclusiveGroup: true,
      checked: checked,
      label: label,
      excludeSemantics: true,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 30,
            height: 30,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: checked ? fill : ink.glass,
              border: Border.all(color: checked ? fill : ink.line),
            ),
            child: MoonIcon(color: checked ? on : ink.ink, size: 16, mark: mark),
          ),
        ),
      ),
    );
  }
}
