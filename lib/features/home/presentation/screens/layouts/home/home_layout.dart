import 'dart:math' as math;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/home/presentation/screens/widgets/area_header.dart';
import 'package:gym_force/features/home/presentation/screens/widgets/area_tiles.dart';
import 'package:gym_force/features/home/presentation/screens/widgets/day_goals.dart';
import 'package:gym_force/features/home/presentation/screens/widgets/day_tab_bar.dart';
import 'package:gym_force/features/home/presentation/screens/widgets/ended_day_card.dart';
import 'package:gym_force/features/home/presentation/screens/widgets/home_header.dart';
import 'package:gym_force/features/home/presentation/screens/widgets/week_strip.dart';
import 'package:gym_force/shared/day_areas/day_area.dart';
import 'package:gym_force/shared/profile/domain/entities/user_profile.dart';
import 'package:gym_force/shared/ui/app_background.dart';
import 'package:material_ui/material_ui.dart';

/// The room the bar of Pebbles takes over the bottom of the screen: its
/// height and a gap over it.
const _barRoom = 96.0;

/// The composition of Home: the header and the week, then one Area at a
/// time — its name, its status and its Tiles — and at the bottom the bar of
/// the Pebbles of all Areas, which switches between them.
///
/// A day before [today] is over: its Pebbles are frozen, and instead of its
/// Tiles an Area shows how the day ended. A day before the user's start was
/// not rated: its Pebbles show that there was nothing to do.
class HomeLayout extends HookWidget {
  const HomeLayout({
    super.key,
    required this.profile,
    this.profileMissing = false,
    required this.onProfileOpened,
    required this.today,
    required this.selectedDate,
    required this.onDateSelected,
    required this.goalsOf,
    required this.areas,
    required this.selectedArea,
    required this.onAreaSelected,
  });

  /// Null while the profile is being read or when there is none.
  final UserProfile? profile;
  final bool profileMissing;
  final VoidCallback onProfileOpened;

  final DateTime today;
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateSelected;

  /// The goals drawn around each day of the week.
  final DayGoalsOf goalsOf;

  final List<DayArea> areas;

  /// One of [areas]. Null only when there are none.
  final DayArea? selectedArea;

  /// Called with the id of the Area to select.
  final ValueChanged<String> onAreaSelected;

  @override
  Widget build(BuildContext context) {
    final selectedArea = this.selectedArea;
    final isToday = DateUtils.isSameDay(selectedDate, today);
    final beforeStart = profile?.isBeforeStart(selectedDate) ?? false;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    // The bar keeps off the edge of a screen that has no inset of its own.
    final bottomInset = math.max(MediaQuery.paddingOf(context).bottom, 20.0);
    final scroll = useScrollController();

    void scrollToTop() {
      if (!scroll.hasClients) return;
      if (reduceMotion) {
        scroll.jumpTo(0);
      } else {
        scroll.animateTo(
          0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
        );
      }
    }

    // Each Area keeps its own scroll position.
    final key = PageStorageKey(selectedArea?.id);
    final padding = EdgeInsets.fromLTRB(20, 12, 20, bottomInset + _barRoom);
    final header = <Widget>[
      HomeHeader(
        profile: profile,
        missing: profileMissing,
        onProfileOpened: onProfileOpened,
      ),
      const SizedBox(height: 16),
      WeekStrip(
        today: today,
        selectedDate: selectedDate,
        onDateSelected: onDateSelected,
        goalsOf: goalsOf,
      ),
      if (selectedArea != null) ...[
        const SizedBox(height: 24),
        AreaHeader(
          area: selectedArea,
          date: selectedDate,
          frozen: !isToday,
          beforeStart: beforeStart,
        ),
        const SizedBox(height: 12),
        if (!isToday)
          EndedDayCard(
            area: selectedArea,
            date: selectedDate,
            beforeStart: beforeStart,
            onTodayOpened: () => onDateSelected(today),
          ),
      ],
    ];
    final tiles = isToday && selectedArea != null
        ? AreaTiles(area: selectedArea)
        : null;

    // Fills the screen even when the content is shorter, so the background
    // reaches the bottom.
    return Stack(
      fit: StackFit.expand,
      children: [
        const AppBackground(),
        SafeArea(
          bottom: false,
          child: kIsWeb
              ? CustomScrollView(
                  key: key,
                  controller: scroll,
                  slivers: [
                    SliverPadding(
                      padding: padding,
                      sliver: SliverMainAxisGroup(
                        slivers: [
                          SliverToBoxAdapter(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: header,
                            ),
                          ),
                          if (tiles != null) tiles,
                        ],
                      ),
                    ),
                  ],
                )
              : SingleChildScrollView(
                  key: key,
                  controller: scroll,
                  padding: padding,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [...header, ?tiles],
                  ),
                ),
        ),
        if (selectedArea != null)
          Positioned(
            left: 16,
            right: 16,
            bottom: bottomInset,
            child: DayTabBar(
              areas: areas,
              selected: selectedArea,
              date: selectedDate,
              frozen: !isToday,
              beforeStart: beforeStart,
              // A tap on the selected Area takes it back to its top.
              onAreaTapped: (area) => area == selectedArea
                  ? scrollToTop()
                  : onAreaSelected(area.id),
            ),
          ),
      ],
    );
  }
}
