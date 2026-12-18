import 'dart:math' as math;

import 'package:gym_force/features/home/presentation/screens/widgets/day_goals.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/formatters/weekday_names.dart';
import 'package:gym_force/shared/ui/formatters/number_format.dart';
import 'package:material_ui/material_ui.dart';

const _radius = BorderRadius.all(Radius.circular(28));

/// Monday to Sunday of the week of [today], on a dark card.
///
/// The selected day is apricot. Today and the days before it can be selected;
/// the days after it are inactive. Around the date of each day up to today
/// stand the icons of its goals ([goalsOf]): a goal that was met in its
/// colour, the others faint.
class WeekStrip extends StatelessWidget {
  const WeekStrip({
    super.key,
    required this.today,
    required this.selectedDate,
    required this.onDateSelected,
    required this.goalsOf,
  });

  final DateTime today;
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateSelected;
  final DayGoalsOf goalsOf;

  @override
  Widget build(BuildContext context) {
    final monday = DateUtils.addDaysToDate(today, 1 - today.weekday);
    final weekdays = WeekdayNames.of(context);

    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.night900,
        borderRadius: _radius,
        boxShadow: [
          BoxShadow(
            color: Color(0x1A343828),
            offset: Offset(0, 12),
            blurRadius: 32,
            spreadRadius: -14,
          ),
        ],
      ),
      child: DecoratedBox(
        decoration: const BoxDecoration(borderRadius: _radius, gradient: _glow),
        child: CustomPaint(
          foregroundPainter: const _RimPainter(),
          child: Padding(
            padding: const EdgeInsets.all(7),
            child: Row(
              spacing: 4,
              children: [
                for (var i = 0; i < DateTime.daysPerWeek; i++)
                  Expanded(
                    child: _Day(
                      label: weekdays.short(DateTime.monday + i),
                      date: DateUtils.addDaysToDate(monday, i),
                      today: today,
                      selectedDate: selectedDate,
                      onDateSelected: onDateSelected,
                      goalsOf: goalsOf,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Where the lighter patch of the card has its middle: the upper right.
const _glowCentre = Alignment(0.72, -0.6);

/// A lighter patch on the dark card, fading out to the left and down.
const _glow = RadialGradient(
  center: _glowCentre,
  radius: 1.13,
  colors: [Color(0xFF535244), Color(0x00535244)],
  stops: [0, 0.7],
  transform: _Widen(),
);

/// Stretches the round patch sideways into an ellipse as flat as the card.
class _Widen extends GradientTransform {
  const _Widen();

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) {
    final centre = _glowCentre.withinRect(bounds);
    final stretch = (0.86 * bounds.width) / (0.8 * bounds.height);
    return Matrix4.identity()
      ..setEntry(0, 0, stretch)
      ..setEntry(0, 3, centre.dx * (1 - stretch));
  }
}

/// A thin line of light along the top edge of the card.
class _RimPainter extends CustomPainter {
  const _RimPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRRect(
      _radius.toRRect(rect).deflate(0.5),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x99FFFEFA), Color(0x00FFFEFA)],
          stops: [0, 0.3],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(_RimPainter oldDelegate) => false;
}

class _Day extends StatelessWidget {
  const _Day({
    required this.label,
    required this.date,
    required this.today,
    required this.selectedDate,
    required this.onDateSelected,
    required this.goalsOf,
  });

  /// The side of the square that holds the date with the goals around it.
  static const _markSize = 42.0;

  final String label;
  final DateTime date;
  final DateTime today;
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateSelected;
  final DayGoalsOf goalsOf;

  @override
  Widget build(BuildContext context) {
    final isSelected = DateUtils.isSameDay(date, selectedDate);
    final isFuture = date.isAfter(today);
    final goals = isFuture ? null : goalsOf(date);
    final onTap = isFuture ? null : () => onDateSelected(date);

    const faint = Color(0x73FFFFFF);
    final ink = isSelected
        ? AppColors.night900
        : isFuture
        ? faint
        : AppColors.surface;
    final labelInk = isSelected
        ? AppColors.brand700
        : isFuture
        ? faint
        : const Color(0xBFFFFFFF);

    return Semantics(
      button: true,
      enabled: !isFuture,
      selected: isSelected,
      label: _spokenName(context.l10n, label, date, goals),
      excludeSemantics: true,
      // Leaving out what is below takes its tap away from screen readers too.
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          constraints: const BoxConstraints(minHeight: 76),
          padding: const EdgeInsets.symmetric(vertical: 8),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.brand200 : const Color(0x00FFDAB7),
            borderRadius: const BorderRadius.all(Radius.circular(22)),
            boxShadow: [
              if (isSelected) ...const [
                BoxShadow(
                  color: Color(0x1A000000),
                  offset: Offset(0, 4),
                  blurRadius: 6,
                  spreadRadius: -1,
                ),
                BoxShadow(
                  color: Color(0x1A000000),
                  offset: Offset(0, 2),
                  blurRadius: 4,
                  spreadRadius: -2,
                ),
              ],
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 2,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.3,
                  fontWeight: FontWeight.w500,
                  color: labelInk,
                ),
              ),
              SizedBox.square(
                dimension: _markSize,
                child: Stack(
                  alignment: Alignment.center,
                  clipBehavior: Clip.none,
                  children: [
                    if (goals != null)
                      for (final MapEntry(key: goal, value: state)
                          in goals.entries)
                        _GoalIcon(
                          goal: goal,
                          state: state,
                          onSelectedDay: isSelected,
                          markSize: _markSize,
                        ),
                    Text(
                      formatWhole(date.day, context.l10n.localeName),
                      style: TextStyle(
                        fontSize: 14,
                        height: 1,
                        fontWeight: FontWeight.w600,
                        fontFeatures: const [FontFeature.tabularFigures()],
                        color: ink,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// E.g. "Pt 27: 4 z 5 celów", or just "Sb 28" for a day without goals.
String _spokenName(
  AppLocalizations l10n,
  String label,
  DateTime date,
  DayGoals? goals,
) {
  final day = '$label ${formatWhole(date.day, l10n.localeName)}';
  if (goals == null) return day;

  final met = goals.values.where((state) => state == DayGoalState.met).length;
  final needed = goals.values
      .where((state) => state != DayGoalState.rest)
      .length;
  return l10n.homeWeekDayGoals(day, met, needed);
}

/// The icon of one goal, at its place on the ring around the date.
class _GoalIcon extends StatelessWidget {
  const _GoalIcon({
    required this.goal,
    required this.state,
    required this.onSelectedDay,
    required this.markSize,
  });

  static const _size = 10.0;

  /// How far from the date the icons stand.
  static const _ringRadius = 16.0;

  final DayGoal goal;
  final DayGoalState state;

  /// Whether the day is the selected, apricot one: the colours are darker on
  /// it.
  final bool onSelectedDay;
  final double markSize;

  @override
  Widget build(BuildContext context) {
    final look = _lookOf(goal);
    // From the top, clockwise, a sixth of the ring apart.
    final angle = goal.index * 2 * math.pi / DayGoal.values.length;

    return Positioned(
      left: markSize / 2 + _ringRadius * math.sin(angle) - _size / 2,
      top: markSize / 2 - _ringRadius * math.cos(angle) - _size / 2,
      child: Icon(
        look.icon,
        size: _size,
        color: switch (state) {
          DayGoalState.met => onSelectedDay ? look.deep : look.bright,
          DayGoalState.open =>
            onSelectedDay ? const Color(0x4D30332C) : const Color(0x4DFFFEFA),
          DayGoalState.rest =>
            onSelectedDay ? const Color(0x2430332C) : const Color(0x24FFFEFA),
        },
      ),
    );
  }
}

/// How a goal is drawn: its icon, and the colour of a met one on the dark
/// card ([bright]) and on the selected day ([deep]).
typedef _GoalLook = ({IconData icon, Color bright, Color deep});

_GoalLook _lookOf(DayGoal goal) => switch (goal) {
  DayGoal.sleep => const (
    icon: Icons.bedtime,
    bright: Color(0xFFF2D184),
    deep: Color(0xFF7A5A14),
  ),
  DayGoal.supplements => const (
    icon: Icons.medication,
    bright: Color(0xFFCFB7DE),
    deep: Color(0xFF63526D),
  ),
  DayGoal.calories => const (
    icon: Icons.local_fire_department,
    bright: Color(0xFFF7A067),
    deep: Color(0xFFAC5026),
  ),
  DayGoal.protein => const (
    icon: Icons.egg,
    bright: Color(0xFFADD39C),
    deep: Color(0xFF48604A),
  ),
  DayGoal.water => const (
    icon: Icons.water_drop,
    bright: Color(0xFF8CCDD0),
    deep: Color(0xFF366963),
  ),
  DayGoal.training => const (
    icon: Icons.fitness_center,
    bright: Color(0xFFA9C0E6),
    deep: Color(0xFF425F75),
  ),
};
