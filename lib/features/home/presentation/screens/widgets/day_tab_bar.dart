import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_force/features/home/presentation/screens/widgets/pebble/pebble.dart';
import 'package:gym_force/shared/ui/pebble/pebble_look.dart';
import 'package:gym_force/features/home/presentation/screens/widgets/pebble/pebble_status.dart';
import 'package:gym_force/shared/day_areas/day_area.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The bar at the bottom of Home: the Pebbles of all [areas] on [date] as
/// its tabs. The [selected] one sits on a dark pill that slides to the tab
/// tapped next.
///
/// Each Pebble shows its Area's status by its colour and motion, with the
/// icon of the status on it; the status in words is in the name of the tab
/// for screen readers.
class DayTabBar extends StatelessWidget {
  const DayTabBar({
    super.key,
    required this.areas,
    required this.selected,
    required this.date,
    this.frozen = false,
    this.beforeStart = false,
    required this.onAreaTapped,
  });

  static const _radius = BorderRadius.all(Radius.circular(32));
  static const _tabRadius = BorderRadius.all(Radius.circular(26));

  final List<DayArea> areas;
  final DayArea selected;
  final DateTime date;

  /// Whether the day is over: its Pebbles stand still under ice.
  final bool frozen;

  /// Whether [date] comes before the user's start. The day was not rated:
  /// the Pebbles show that there was nothing to do.
  final bool beforeStart;

  /// Called with the Area of the tab that was tapped, the selected one too.
  final ValueChanged<DayArea> onAreaTapped;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final index = areas.indexOf(selected);

    return Semantics(
      container: true,
      label: context.l10n.homeAreasLabel,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          borderRadius: _radius,
          boxShadow: [
            BoxShadow(
              color: Color(0x59343828),
              offset: Offset(0, 10),
              blurRadius: 30,
              spreadRadius: -10,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: _radius,
          // What scrolls under the bar shows through it only as a blur.
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.surface.withValues(alpha: 0.95),
                borderRadius: _radius,
                border: Border.all(color: AppColors.rule),
              ),
              child: Padding(
                padding: const EdgeInsets.all(7),
                child: Stack(
                  children: [
                    if (index >= 0)
                      Positioned.fill(
                        child: AnimatedAlign(
                          // From the first tab on the left to the last one
                          // on the right.
                          alignment: Alignment(
                            areas.length > 1
                                ? 2 * index / (areas.length - 1) - 1
                                : 0,
                            0,
                          ),
                          duration: reduceMotion
                              ? Duration.zero
                              : const Duration(milliseconds: 500),
                          curve: const Cubic(0.32, 0.72, 0, 1),
                          child: FractionallySizedBox(
                            widthFactor: 1 / areas.length,
                            heightFactor: 1,
                            child: const DecoratedBox(
                              decoration: BoxDecoration(
                                color: AppColors.night900,
                                borderRadius: _tabRadius,
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0x0D000000),
                                    offset: Offset(0, 1),
                                    blurRadius: 2,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    Row(
                      children: [
                        for (final area in areas)
                          Expanded(
                            child: _Tab(
                              area: area,
                              date: date,
                              frozen: frozen,
                              beforeStart: beforeStart,
                              selected: area == selected,
                              onTap: () => onAreaTapped(area),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// One tab: the Pebble of [area] with the icon of its status, and the name
/// of the Area under it.
class _Tab extends ConsumerWidget {
  const _Tab({
    required this.area,
    required this.date,
    required this.frozen,
    required this.beforeStart,
    required this.selected,
    required this.onTap,
  });

  final DayArea area;
  final DateTime date;
  final bool frozen;
  final bool beforeStart;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Null while the status is not known.
    final status = beforeStart
        ? DayAreaStatus.none
        : ref.watch(area.statusProvider(date)).value;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final name = area.name(context.l10n);

    return Semantics(
      button: true,
      selected: selected,
      label: status == null
          ? name
          : context.l10n.homeAreaState(
              name,
              pebbleStatusLabel(context.l10n, status, frozen: frozen),
            ),
      excludeSemantics: true,
      // Leaving out what is below takes its tap away from screen readers too.
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.only(top: 6, bottom: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 2,
            children: [
              SizedBox.square(
                dimension: 40,
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: [
                    Pebble(
                      area: area,
                      date: date,
                      size: 36,
                      frozen: frozen,
                      beforeStart: beforeStart,
                    ),
                    if (status != null)
                      Positioned(
                        right: -2,
                        bottom: -2,
                        child: _StatusBadge(status: status),
                      ),
                  ],
                ),
              ),
              AnimatedDefaultTextStyle(
                duration: reduceMotion
                    ? Duration.zero
                    : const Duration(milliseconds: 300),
                style: TextStyle(
                  fontSize: 11.5,
                  height: 1.25,
                  fontWeight: FontWeight.w600,
                  color: selected ? AppColors.surface : AppColors.inkMuted,
                ),
                child: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The icon of [status] on a small light disc, at the corner of a Pebble.
class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});

  final DayAreaStatus status;

  @override
  Widget build(BuildContext context) => Container(
    width: 18,
    height: 18,
    alignment: Alignment.center,
    decoration: const BoxDecoration(
      color: AppColors.surface,
      shape: BoxShape.circle,
      boxShadow: [
        BoxShadow(
          color: Color(0x40292B26),
          offset: Offset(0, 1),
          blurRadius: 3,
        ),
      ],
    ),
    child: Icon(
      pebbleStatusIcon(status),
      size: 13,
      color: PebbleLook.of(status).ink,
    ),
  );
}
