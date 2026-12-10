import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:health_force_mockup/features/home/presentation/screens/widgets/pebble/pebble_stone.dart';
import 'package:health_force_mockup/shared/day_areas/day_area.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';

/// The marker of an Area on Home: a stone, [size] wide, that shows the
/// Area's status on [date].
///
/// Watches the status itself, so a change or a failure of one Area does not
/// touch the other Pebbles.
class Pebble extends ConsumerWidget {
  const Pebble({
    super.key,
    required this.area,
    required this.date,
    this.size = 62,
    this.frozen = false,
  });

  final DayArea area;

  final DateTime date;

  final double size;

  /// Whether the day is over. The Pebble then stands still under ice.
  final bool frozen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(area.statusProvider(date));
    // A status that was read once stays on screen while it is read again.
    final known = status.value;

    return SizedBox.square(
      dimension: size,
      child: Center(
        child: known == null && status.hasError
            ? _FailedDot(size: size * 0.22)
            : PebbleStone(
                // Until the status is read, the stone is plain.
                status: known ?? DayAreaStatus.none,
                icon: area.icon,
                size: size,
                frozen: frozen,
              ),
      ),
    );
  }
}

/// Shown instead of the stone when the status could not be read.
class _FailedDot extends StatelessWidget {
  const _FailedDot({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: const DecoratedBox(
      decoration: BoxDecoration(color: AppColors.ink, shape: BoxShape.circle),
    ),
  );
}
