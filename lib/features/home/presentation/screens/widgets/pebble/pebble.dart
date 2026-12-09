import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:health_force_mockup/shared/ui/glass_card.dart';
import 'package:health_force_mockup/features/home/presentation/screens/widgets/pebble/pebble_caption.dart';
import 'package:health_force_mockup/shared/ui/pebble/pebble_stone.dart';
import 'package:health_force_mockup/shared/day_areas/day_area.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';

/// The marker of an Area on Home: a stone that shows the Area's status on
/// [date], with the Area's name and the status under it.
///
/// Watches the status itself, so a change or a failure of one Area does not
/// touch the other Pebbles.
class Pebble extends ConsumerWidget {
  const Pebble({
    super.key,
    required this.area,
    required this.date,
    this.frozen = false,
    this.beforeStart = false,
    this.selected = false,
    this.onTap,
  });

  final DayArea area;

  final DateTime date;

  /// Whether the day is over. The Pebble then stands still under ice.
  final bool frozen;

  /// Whether [date] comes before the user's start. The day was not rated:
  /// the Pebble shows that there was nothing to do, without asking the Area.
  final bool beforeStart;

  /// Whether the Area's Tiles are open under the Pebbles.
  final bool selected;

  /// Called when the Pebble is tapped. Null when there is nothing to open.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = beforeStart
        ? const AsyncData(DayAreaStatus.none)
        : ref.watch(area.statusProvider(date));
    // A status that was read once stays on screen while it is read again.
    final known = status.value;

    final content = Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 12),
      child: Column(
        children: [
          SizedBox.square(
            dimension: 76,
            child: Center(
              child: known == null && status.hasError
                  ? const _FailedDot()
                  : PebbleStone(
                      // Until the status is read, the stone is plain.
                      status: known ?? DayAreaStatus.none,
                      icon: area.icon,
                      frozen: frozen,
                    ),
            ),
          ),
          const SizedBox(height: 4),
          PebbleCaption(name: area.name, status: known, frozen: frozen),
        ],
      ),
    );

    return Semantics(
      button: onTap != null,
      selected: selected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Stack(
          children: [
            if (selected) const Positioned.fill(child: GlassCard()),
            content,
          ],
        ),
      ),
    );
  }
}

/// Shown instead of the stone when the status could not be read.
class _FailedDot extends StatelessWidget {
  const _FailedDot();

  @override
  Widget build(BuildContext context) => const SizedBox.square(
    dimension: 14,
    child: DecoratedBox(
      decoration: BoxDecoration(color: AppColors.ink, shape: BoxShape.circle),
    ),
  );
}
