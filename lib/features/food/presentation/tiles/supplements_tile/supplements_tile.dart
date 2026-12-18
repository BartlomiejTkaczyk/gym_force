import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/food/domain/entities/day_supplement.dart';
import 'package:gym_force/features/food/presentation/tiles/supplements_tile/burst.dart';
import 'package:gym_force/features/food/presentation/tiles/supplements_tile/supplement_card.dart';
import 'package:gym_force/features/food/presentation/view_models/day_supplements_view_model.dart';
import 'package:gym_force/shared/clock/today_provider.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/supplements/supplement_art.dart';
import 'package:gym_force/shared/supplements/supplement_color.dart';
import 'package:gym_force/shared/supplements/supplement_palette.dart';
import 'package:gym_force/shared/supplements/supplement_shape.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/tile_card.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Suplementy: what the user has taken today. On top how many are taken out
/// of how many and a bar with a part per supplement; under it a card per
/// supplement, three in a row. A tap on a card takes the supplement or takes
/// it back; it is stored at once. Taking one makes the number jump; the
/// day's last one bursts out of it in every colour.
class SupplementsTile extends ConsumerWidget {
  const SupplementsTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = ref.watch(todayProvider);
    final supplements = ref.watch(daySupplementsViewModelProvider(today));

    Future<void> toggle(String id) async {
      final result = await ref
          .read(daySupplementsViewModelProvider(today).notifier)
          .toggle(id);
      if (result is Err && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.commonChangeSaveFailed)),
        );
      }
    }

    return TileCard(
      icon: Icons.medication_outlined,
      title: context.l10n.foodSupplementsTileTitle,
      child: switch (supplements) {
        AsyncData(:final value) when value.isEmpty => _Note(
          context.l10n.foodSupplementsEmpty,
        ),
        AsyncData(:final value) => _Supplements(value, onToggle: toggle),
        AsyncError() => _Note(context.l10n.foodSupplementsLoadFailed),
        _ => const SizedBox(height: 96),
      },
    );
  }
}

class _Note extends StatelessWidget {
  const _Note(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(fontSize: 13, color: AppColors.inkMuted),
  );
}

/// The count, the bar and the cards.
class _Supplements extends HookWidget {
  const _Supplements(this.supplements, {required this.onToggle});

  final List<DaySupplement> supplements;
  final ValueChanged<String> onToggle;

  /// The bits of the day's last one also come in this green.
  static const _finaleGreen = Color(0xFF567465);

  @override
  Widget build(BuildContext context) {
    final done = supplements.where((s) => s.taken).length;
    final left = supplements.length - done;
    final columns = supplements.length.clamp(1, 3);
    final allColors = [
      for (final s in supplements) ...[s.color.tones.base, s.color.tones.light],
    ];
    // The number's jump: 120 ms after the tap, then 520 ms.
    final pop = useAnimationController(
      duration: const Duration(milliseconds: 640),
    );
    final confetti = useState<BurstShot?>(null);
    final still = MediaQuery.disableAnimationsOf(context);

    void tap(DaySupplement supplement) {
      if (!supplement.taken && !still) {
        pop.forward(from: 0);
        if (left == 1) {
          confetti.value = BurstShot(
            colors: [...allColors, _finaleGreen],
            count: 24,
            distance: 70,
            delay: const Duration(milliseconds: 260),
          );
        }
      }
      onToggle(supplement.id);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        _Count(
          done: done,
          count: supplements.length,
          pop: pop,
          confetti: confetti.value,
        ),
        _Bar(
          parts: [
            for (final s in supplements)
              (color: s.color.tones.base, filled: s.taken),
          ],
        ),
        // Rows of [columns]; the cards of a row are as tall as the tallest.
        for (var first = 0; first < supplements.length; first += columns)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 8,
              children: [
                for (var index = first; index < first + columns; index++)
                  Expanded(
                    child: index >= supplements.length
                        ? const SizedBox()
                        : SupplementCard(
                            key: ValueKey(supplements[index].id),
                            name: supplements[index].name,
                            dose: supplements[index].dose,
                            shape: supplements[index].shape,
                            color: supplements[index].color,
                            reminderMinuteOfDay:
                                supplements[index].reminderMinuteOfDay,
                            taken: supplements[index].taken,
                            floatDelay: Duration(milliseconds: index * 450),
                            finale: left == 1 && !supplements[index].taken,
                            finaleColors: allColors,
                            onTap: () => tap(supplements[index]),
                          ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

/// The pill, the number taken big, and out of how many. [pop] makes the
/// number jump; [confetti] bursts out of it.
class _Count extends StatelessWidget {
  const _Count({
    required this.done,
    required this.count,
    required this.pop,
    required this.confetti,
  });

  final int done;
  final int count;
  final Animation<double> pop;
  final BurstShot? confetti;

  static const _spring = Cubic(0.34, 1.56, 0.64, 1);

  /// The number's size at [t] of [pop]: up to 1.16 and back, springy.
  static double _scaleAt(double t) {
    if (t == 0 || t == 1) return 1;
    final p = const Interval(120 / 640, 1, curve: _spring).transform(t);
    return p <= 0.5 ? 1 + 0.16 * p / 0.5 : 1.16 - 0.16 * (p - 0.5) / 0.5;
  }

  @override
  Widget build(BuildContext context) => Semantics(
    label: context.l10n.foodSupplementsTaken(done, count),
    excludeSemantics: true,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 10,
      children: [
        const SupplementArt(
          shape: SupplementShape.capsule,
          color: SupplementColor.violet,
          width: 32,
          tilt: -35,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          spacing: 6,
          children: [
            Burst(
              shot: confetti,
              child: ScaleTransition(
                scale: pop.drive(Animatable.fromCallback(_scaleAt)),
                child: Text(
                  '$done',
                  style: const TextStyle(
                    fontSize: 38,
                    height: 1,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.8,
                    fontFeatures: [FontFeature.tabularFigures()],
                    color: AppColors.ink,
                  ),
                ),
              ),
            ),
            Text(
              context.l10n.foodSupplementsTakenOf(count),
              style: const TextStyle(fontSize: 15, color: AppColors.inkSubtle),
            ),
          ],
        ),
      ],
    ),
  );
}

/// A part per supplement, filling with its colour once it is taken.
class _Bar extends StatelessWidget {
  const _Bar({required this.parts});

  final List<({Color color, bool filled})> parts;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Row(
      spacing: 4,
      children: [
        for (final part in parts)
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(3)),
              child: SizedBox(
                height: 6,
                child: ColoredBox(
                  color: const Color(0x1A292B26),
                  child: AnimatedFractionallySizedBox(
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeOut,
                    alignment: Alignment.centerLeft,
                    widthFactor: part.filled ? 1 : 0,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: part.color,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(3),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    ),
  );
}
