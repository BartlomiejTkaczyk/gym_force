import 'package:health_force_mockup/core/result/result.dart';
import 'package:health_force_mockup/features/food/domain/entities/day_supplement.dart';
import 'package:health_force_mockup/features/food/presentation/view_models/day_supplements_view_model.dart';
import 'package:health_force_mockup/features/food/presentation/tiles/supplements_tile/supplement_card.dart';
import 'package:health_force_mockup/shared/supplements/supplement_art.dart';
import 'package:health_force_mockup/shared/supplements/supplement_color.dart';
import 'package:health_force_mockup/shared/supplements/supplement_palette.dart';
import 'package:health_force_mockup/shared/supplements/supplement_shape.dart';
import 'package:health_force_mockup/shared/clock/today_provider.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:health_force_mockup/shared/ui/tile_card.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Suplementy: what the user has taken today. On top how many are taken out
/// of how many and a bar with a part per supplement; under it a card per
/// supplement, three in a row. A tap on a card takes the supplement or takes
/// it back; it is stored at once.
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
          const SnackBar(content: Text('Nie udało się zapisać zmiany.')),
        );
      }
    }

    return TileCard(
      icon: Icons.medication_outlined,
      title: 'Suplementy',
      child: switch (supplements) {
        AsyncData(:final value) when value.isEmpty => const _Note(
          'Nie masz suplementów – dodasz je w Profilu.',
        ),
        AsyncData(:final value) => _Supplements(value, onToggle: toggle),
        AsyncError() => const _Note('Nie udało się wczytać suplementów.'),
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
class _Supplements extends StatelessWidget {
  const _Supplements(this.supplements, {required this.onToggle});

  final List<DaySupplement> supplements;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    final done = supplements.where((s) => s.taken).length;
    final columns = supplements.length.clamp(1, 3);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        _Count(done: done, count: supplements.length),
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
                            onTap: () => onToggle(supplements[index].id),
                          ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

/// The pill, the number taken big, and out of how many.
class _Count extends StatelessWidget {
  const _Count({required this.done, required this.count});

  final int done;
  final int count;

  @override
  Widget build(BuildContext context) => Semantics(
    label: '$done z $count wzięte',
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
            Text(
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
            Text(
              'z $count wzięte',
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
