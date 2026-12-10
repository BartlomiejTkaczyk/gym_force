import 'dart:async';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:health_force_mockup/features/training/domain/entities/week_plan.dart';
import 'package:health_force_mockup/features/training/domain/enums/week_training_status.dart';
import 'package:health_force_mockup/features/training/presentation/tiles/week_plan_tile/kettlebell.dart';
import 'package:health_force_mockup/features/training/presentation/tiles/week_plan_tile/rack_bell.dart';
import 'package:health_force_mockup/features/training/presentation/tiles/week_plan_tile/status_choice.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:health_force_mockup/shared/ui/formatters/weekday_names.dart';
import 'package:material_ui/material_ui.dart';

/// The stage, from its top: the mat with the bells that have no day yet,
/// under it the rack with its shelf, and the names of the days.
const _matHeight = StatusChoice.height;

/// Where the bells on the mat stand, and how much smaller they are.
const _matFloor = 50.0;
const _matScale = 0.72;

/// The middle of the first bell on the mat, and how far the next one is.
const _matFirst = 30.0;
const _matStep = 44.0;

/// A carried bell is over the mat while the top of its box is above this.
const _matReach = 30.0;

const _rackTop = 70.0;
const _shelfTop = _rackTop + 59;
const _shelfHeight = 13.0;
const _namesTop = _rackTop + 64 + 15;
const _nameHeight = 20.0;
const _stageHeight = _namesTop + _nameHeight;

/// A bell in hand hangs this much above where it would stand, and its box
/// never leaves the stage: its top stays between these.
const _carryHeight = 12.0;
const _carryTopMin = -10.0;
const _carryTopMax = _rackTop + 6;

/// A press moved less than this is a tap.
const _tapSlop = 6.0;

/// How high the bell whose status is open is lifted.
const _pickedLift = 5.0;

/// The days in the accusative, as in "na środę", by [DateTime.weekday].
const _accusative = [
  'poniedziałek',
  'wtorek',
  'środę',
  'czwartek',
  'piątek',
  'sobotę',
  'niedzielę',
];

/// The week as a kettlebell rack, Monday to Sunday, with a kettlebell for
/// every training of [plan].
///
/// On top is the mat with the bells that have no day yet. Under it is the
/// rack: a bell on every training day, the day of the month painted on it.
/// Its colour is its training: graphite in the plan, apricot today's, sea
/// green and going up and down while the training is on, green with a tick
/// done, red and knocked over missed. A day off is an empty place with just its
/// number.
///
/// Any bell can be picked up and carried; the places it can be put on show
/// a bell's outline. Let go over a day off it stands there, over a day with
/// a training the two swap, over the mat it is put away, anywhere else it
/// goes back. Only the bell of a training going on stays put.
///
/// A tap on a bell on the rack opens its status over the mat; a press
/// anywhere else closes it. Under the rack a line says what can be done.
class WeekRack extends HookWidget {
  const WeekRack({
    super.key,
    required this.plan,
    required this.today,
    required this.onStatusChosen,
    required this.onTrainingPut,
  });

  final WeekPlan plan;
  final DateTime today;

  /// Called with the weekday of a training and what it was set to:
  /// planned, done or missed.
  final void Function(int weekday, WeekTrainingStatus status) onStatusChosen;

  /// Called when a bell was put somewhere else, with the weekday it stood
  /// on and the one it stands on now; null is the mat.
  final void Function({required int? from, required int? to}) onTrainingPut;

  @override
  Widget build(BuildContext context) {
    // The weekday of the bell whose status is open.
    final picked = useState<int?>(null);
    // The bell pressed or carried, and the press it is held by.
    final carry = useState<_Carry?>(null);
    final press = useRef<_Press?>(null);
    final landed = useState<_Nudge?>(null);
    final refused = useState<_Nudge?>(null);
    final ids = useMemoized(_BellIds.new);
    final choiceGroup = useMemoized(Object.new);
    final still = MediaQuery.disableAnimationsOf(context);

    useEffect(
      () =>
          () => press.value?.stillTimer?.cancel(),
      const [],
    );

    ids.follow(plan);
    final bells = [
      for (final training in plan.trainings)
        if (training.weekday case final weekday?)
          _RackBell(
            id: ids.byDay[weekday]!,
            weekday: weekday,
            look: _lookOf(training, plan, today),
          ),
      for (final (slot, id) in ids.onMat.indexed)
        _RackBell(id: id, slot: slot, look: BellLook.spare),
    ];
    final spareCount = ids.onMat.length;

    bool isToday(int weekday) => plan.dateOf(weekday).isAtSameMomentAs(today);
    String dayLabelOf(int weekday) =>
        '${WeekdayNames.full(weekday)} ${plan.dateOf(weekday).day}';

    final held = carry.value;
    final carried = held != null && held.moved ? held : null;
    final pickedTraining = switch (picked.value) {
      final weekday? => plan.trainingOn(weekday),
      null => null,
    };
    final canDrop =
        carried != null && plan.canPut(from: carried.from, to: carried.over);
    // Whether the carried bell would go to [place] if let go now; null is
    // the mat.
    bool aimedAt(int? place) => canDrop && carried.over == place;

    void nudge(ValueNotifier<_Nudge?> counter, int id) =>
        counter.value = _Nudge(id, (counter.value?.count ?? 0) + 1);

    final String hint;
    if (carried != null) {
      final over = carried.over;
      if (over == carried.from) {
        hint = carried.from == null
            ? 'Przenieś odważnik nad wybrany dzień.'
            : 'Przenieś odważnik nad wybrany dzień albo odstaw go na matę.';
      } else if (over == null) {
        hint = 'Upuść, żeby odstawić trening na matę.';
      } else if (!canDrop) {
        hint = plan.trainingOn(over)?.status == WeekTrainingStatus.active
            ? 'Tego dnia trwa trening.'
            : 'W tym dniu już jest trening.';
      } else if (plan.trainingOn(over) != null) {
        hint = 'Upuść, żeby zamienić treningi miejscami.';
      } else {
        hint = 'Upuść, żeby ustawić trening na ${_accusative[over - 1]}.';
      }
    } else if (pickedTraining case WeekTraining(:final weekday?)) {
      final day = dayLabelOf(weekday);
      hint =
          '${day[0].toUpperCase()}${day.substring(1)}: '
          'wybierz status treningu.';
    } else if (spareCount > 0) {
      hint =
          'Przenieś odważnik z maty na dzień, w którym chcesz trenować. '
          'Stuknij ustawiony, żeby zmienić jego status.';
    } else {
      hint =
          'Przeciągnij odważnik, żeby zmienić dzień treningu. '
          'Stuknij go, żeby zmienić status.';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          container: true,
          label: 'Treningi w tym tygodniu',
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final cell = width / 7;
              // The middle of a bell's place along the stage, and the top
              // of its box; a null weekday is the mat.
              double middleOf(int? weekday, int slot) => weekday == null
                  ? _matFirst + slot * _matStep
                  : (weekday - 0.5) * cell;
              double topOf(int? weekday) => weekday == null
                  ? _matFloor - Kettlebell.size.height
                  : _rackTop;
              // The top of a bell in hand, for where it would stand.
              double carriedTop(double top) =>
                  (top - _carryHeight).clamp(_carryTopMin, _carryTopMax);

              void pressDown(_RackBell bell, PointerDownEvent event) {
                // A press still going on is over: the new one takes its
                // place, and its bell goes back.
                press.value?.stillTimer?.cancel();
                carry.value = null;
                final movable = bell.look != BellLook.active;
                press.value = _Press(
                  pointer: event.pointer,
                  bell: bell,
                  start: event.position,
                  movable: movable,
                  wasPicked:
                      bell.weekday != null && picked.value == bell.weekday,
                );
                if (!movable) return;
                final top = topOf(bell.weekday);
                carry.value = _Carry(
                  id: bell.id,
                  from: bell.weekday,
                  slot: bell.slot,
                  dy: carriedTop(top) - top,
                  over: bell.weekday,
                );
              }

              void pressMove(PointerMoveEvent event) {
                final pressed = press.value;
                if (pressed == null || event.pointer != pressed.pointer) {
                  return;
                }
                final moved = event.position - pressed.start;
                if (!pressed.moved && moved.distance < _tapSlop) return;
                if (!pressed.movable) {
                  // Pulled at, the bell of a training going on stays.
                  if (!pressed.moved) nudge(refused, pressed.bell.id);
                  pressed.moved = true;
                  return;
                }
                pressed.moved = true;

                final bell = pressed.bell;
                final placeMiddle = middleOf(bell.weekday, bell.slot);
                final placeTop = topOf(bell.weekday);
                final middle = (placeMiddle + moved.dx).clamp(
                  cell * 0.3,
                  width - cell * 0.3,
                );
                final top = carriedTop(placeTop + moved.dy);
                // It hangs from the hand: the faster it is carried, the
                // further it swings behind, and it hangs straight again
                // once the hand is still.
                final tilt = ((event.position.dx - pressed.lastX) * 1.6).clamp(
                  -16.0,
                  16.0,
                );
                pressed.lastX = event.position.dx;
                pressed.stillTimer?.cancel();
                pressed.stillTimer = Timer(
                  const Duration(milliseconds: 90),
                  () => carry.value = carry.value?.straight(),
                );

                picked.value = null;
                carry.value = _Carry(
                  id: bell.id,
                  from: bell.weekday,
                  slot: bell.slot,
                  dx: middle - placeMiddle,
                  dy: top - placeTop,
                  tilt: still ? 0 : tilt,
                  over: top < _matReach
                      ? null
                      : (middle / cell).floor().clamp(0, 6) + DateTime.monday,
                  moved: true,
                );
              }

              void pressUp(PointerUpEvent event) {
                final pressed = press.value;
                if (pressed == null || event.pointer != pressed.pointer) {
                  return;
                }
                press.value = null;
                pressed.stillTimer?.cancel();
                final let = carry.value;
                carry.value = null;

                final bell = pressed.bell;
                if (!pressed.moved) {
                  // A tap: the bell goes back down, and on the rack its
                  // status opens or closes.
                  if (let != null) nudge(landed, bell.id);
                  if (bell.weekday != null) {
                    picked.value = pressed.wasPicked ? null : bell.weekday;
                  }
                  return;
                }
                if (let == null) return;
                nudge(landed, bell.id);
                if (let.over != let.from &&
                    plan.canPut(from: let.from, to: let.over)) {
                  ids.put(id: bell.id, from: let.from, to: let.over);
                  onTrainingPut(from: let.from, to: let.over);
                }
              }

              // The press was taken away: the bell goes back.
              void pressCancel(PointerCancelEvent event) {
                final pressed = press.value;
                if (pressed == null || event.pointer != pressed.pointer) {
                  return;
                }
                press.value = null;
                pressed.stillTimer?.cancel();
                carry.value = null;
              }

              Widget bellAt(_RackBell bell) {
                final weekday = bell.weekday;
                final inHand = held != null && held.id == bell.id;
                final moving = inHand && held.moved;
                final isPicked = weekday != null && weekday == picked.value;

                return AnimatedPositioned(
                  key: ValueKey(bell.id),
                  duration: moving || still ? Duration.zero : bellSlideDuration,
                  curve: bellSlideCurve,
                  top: topOf(weekday),
                  left:
                      middleOf(weekday, bell.slot) -
                      Kettlebell.size.width / 2 +
                      (moving ? held.dx : 0),
                  child: TapRegion(
                    // A press on the bell whose status is open closes it
                    // as a tap, not as a press outside.
                    groupId: isPicked ? choiceGroup : null,
                    child: RackBell(
                      look: bell.look,
                      label: weekday == null
                          ? bell.look.label
                          : '${dayLabelOf(weekday)}'
                                '${isToday(weekday) ? ', dziś' : ''}, '
                                '${bell.look.label}',
                      number: weekday == null ? null : plan.dateOf(weekday).day,
                      small: weekday == null,
                      picked: isPicked,
                      inHand: inHand,
                      following: moving,
                      offsetY: inHand
                          ? held.dy
                          : isPicked
                          ? -_pickedLift
                          : 0,
                      tilt: inHand ? held.tilt : 0,
                      landed: landed.value?.countFor(bell.id) ?? 0,
                      refused: refused.value?.countFor(bell.id) ?? 0,
                      onTap: weekday == null
                          ? null
                          : () => picked.value = isPicked ? null : weekday,
                      onPointerDown: (event) => pressDown(bell, event),
                      onPointerMove: pressMove,
                      onPointerUp: pressUp,
                      onPointerCancel: pressCancel,
                    ),
                  ),
                );
              }

              // A knocked-over bell is longer than its place: its ends go
              // behind its neighbours. The bell whose status is open is in
              // front of the rest, and the one in hand in front of all.
              int layerOf(_RackBell bell) {
                if (bell.weekday != null && bell.weekday == picked.value) {
                  return 2;
                }
                return bell.look == BellLook.missed ? 0 : 1;
              }

              final standing = [
                for (final bell in bells)
                  if (bell.id != held?.id) bell,
              ]..sort((a, b) => layerOf(a).compareTo(layerOf(b)));
              final bellInHand = bells
                  .where((bell) => bell.id == held?.id)
                  .firstOrNull;

              return SizedBox(
                height: _stageHeight,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      height: _matHeight,
                      child: _Mat(
                        empty: spareCount == 0 && carried == null,
                        // A bell from the rack can be put away on it.
                        aimed: aimedAt(null) && carried?.from != null,
                      ),
                    ),
                    // The place of the next bell put away, or of the one
                    // just picked up from the mat.
                    Positioned(
                      top: topOf(null),
                      left:
                          middleOf(
                            null,
                            carried != null && carried.from == null
                                ? carried.slot
                                : spareCount,
                          ) -
                          Kettlebell.size.width / 2,
                      child: ExcludeSemantics(
                        child: Transform.scale(
                          scale: _matScale,
                          alignment: Alignment.bottomCenter,
                          child: KettlebellPlace(
                            color: aimedAt(null)
                                ? AppColors.brand600
                                : AppColors.inkSubtle,
                            open: carried != null,
                          ),
                        ),
                      ),
                    ),
                    const Positioned(
                      top: _shelfTop,
                      left: 0,
                      right: 0,
                      height: _shelfHeight,
                      child: _Shelf(),
                    ),
                    for (
                      var weekday = DateTime.monday;
                      weekday <= DateTime.sunday;
                      weekday++
                    ) ...[
                      Positioned(
                        top: _rackTop,
                        left: middleOf(weekday, 0) - Kettlebell.size.width / 2,
                        child: ExcludeSemantics(
                          child: _DayPlace(
                            dayOfMonth: plan.dateOf(weekday).day,
                            // A bell stands here. The place of the carried
                            // one is free while it is away.
                            taken:
                                plan.trainingOn(weekday) != null &&
                                carried?.from != weekday,
                            open: carried != null,
                            aimed: aimedAt(weekday),
                          ),
                        ),
                      ),
                      Positioned(
                        top: _namesTop,
                        left: (weekday - 1) * cell,
                        width: cell,
                        height: _nameHeight,
                        child: ExcludeSemantics(
                          child: _DayName(
                            WeekdayNames.short(weekday),
                            today: isToday(weekday),
                            aimed: aimedAt(weekday),
                          ),
                        ),
                      ),
                    ],
                    for (final bell in standing) bellAt(bell),
                    if (pickedTraining case WeekTraining(
                      :final weekday?,
                      :final status,
                    ))
                      Positioned(
                        // Keeps its place among the bells, which change
                        // their order.
                        key: const ValueKey('status choice'),
                        top: 0,
                        left: 0,
                        right: 0,
                        child: TapRegion(
                          groupId: choiceGroup,
                          onTapOutside: (_) => picked.value = null,
                          child: StatusChoice(
                            // Another bell's choice comes in anew.
                            key: ValueKey(weekday),
                            status: status,
                            dayLabel: dayLabelOf(weekday),
                            tipX: middleOf(weekday, 0),
                            onChosen: (chosen) {
                              picked.value = null;
                              if (chosen == status) return;
                              onStatusChosen(weekday, chosen);
                              nudge(landed, ids.byDay[weekday]!);
                            },
                          ),
                        ),
                      ),
                    if (bellInHand != null) bellAt(bellInHand),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        ConstrainedBox(
          // Two lines, so the card keeps its height when the line changes.
          constraints: const BoxConstraints(minHeight: 34),
          child: Semantics(
            liveRegion: true,
            child: Text(
              hint,
              style: const TextStyle(
                fontSize: 12,
                height: 17 / 12,
                color: AppColors.inkMuted,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// How the bell of [training], which has a day, shows it in [plan].
BellLook _lookOf(WeekTraining training, WeekPlan plan, DateTime today) =>
    switch (training.status) {
      WeekTrainingStatus.planned =>
        plan.dateOf(training.weekday!).isAtSameMomentAs(today)
            ? BellLook.todo
            : BellLook.plan,
      WeekTrainingStatus.active => BellLook.active,
      WeekTrainingStatus.done => BellLook.done,
      WeekTrainingStatus.missed => BellLook.missed,
    };

/// A kettlebell and where it stands: on [weekday], or on the mat at [slot]
/// from the left when [weekday] is null.
class _RackBell {
  const _RackBell({
    required this.id,
    required this.look,
    this.weekday,
    this.slot = 0,
  });

  /// Stays with the bell wherever it is put.
  final int id;
  final BellLook look;
  final int? weekday;
  final int slot;
}

/// Gives every kettlebell a number that stays with it wherever it is put,
/// so a bell travels to its new place and does not turn up there.
class _BellIds {
  var _next = 0;

  /// The bell on each training day, by weekday.
  final byDay = <int, int>{};

  /// The bells on the mat, from the left.
  final onMat = <int>[];

  /// Brings the numbers in line with [plan]: a bell for every training.
  void follow(WeekPlan plan) {
    final days = {for (final training in plan.trainings) ?training.weekday};
    byDay.removeWhere((weekday, _) => !days.contains(weekday));
    for (final weekday in days) {
      byDay.putIfAbsent(weekday, () => _next++);
    }
    final spare = plan.withoutDayCount;
    while (onMat.length < spare) {
      onMat.add(_next++);
    }
    if (onMat.length > spare) onMat.removeRange(spare, onMat.length);
  }

  /// Takes the bell [id] from [from] to [to]; null is the mat. A bell
  /// already on [to] goes to [from].
  void put({required int id, required int? from, required int? to}) {
    if (to == null) {
      byDay.remove(from);
      onMat.add(id);
    } else if (from == null) {
      onMat.remove(id);
      byDay[to] = id;
    } else {
      final other = byDay[to];
      byDay[to] = id;
      if (other == null) {
        byDay.remove(from);
      } else {
        byDay[from] = other;
      }
    }
  }
}

/// A press on a bell, from its start to its end.
class _Press {
  _Press({
    required this.pointer,
    required this.bell,
    required this.start,
    required this.movable,
    required this.wasPicked,
  }) : lastX = start.dx;

  final int pointer;
  final _RackBell bell;

  /// Where on the screen it started.
  final Offset start;

  /// False for the bell of a training going on.
  final bool movable;

  /// Whether the status of the bell was open when the press started.
  final bool wasPicked;

  /// Where the press was at its last move, for the swing of the bell.
  double lastX;

  /// Whether the press has moved far enough to be a carry.
  bool moved = false;

  /// Runs out when the hand has been still for a moment.
  Timer? stillTimer;
}

/// The bell in hand: pressed, or carried once it has [moved].
class _Carry {
  const _Carry({
    required this.id,
    required this.from,
    required this.slot,
    required this.dy,
    required this.over,
    this.dx = 0,
    this.tilt = 0,
    this.moved = false,
  });

  final int id;

  /// Where the bell stands: its weekday, or null and its [slot] on the mat.
  final int? from;
  final int slot;

  /// How far from its place it is.
  final double dx;
  final double dy;

  /// Its swing, in degrees.
  final double tilt;

  /// What it is over: a weekday, or null for the mat.
  final int? over;
  final bool moved;

  /// The same bell hanging straight.
  _Carry straight() => _Carry(
    id: id,
    from: from,
    slot: slot,
    dx: dx,
    dy: dy,
    over: over,
    moved: moved,
  );
}

/// The latest bell to be set down, or to refuse to move, and how many times
/// any bell was by then.
class _Nudge {
  const _Nudge(this.id, this.count);

  final int id;
  final int count;

  /// [count] for the bell [id], 0 for any other.
  int countFor(int id) => id == this.id ? count : 0;
}

/// The mat: a pressed-in field the bells without a day stand on. An [empty]
/// one says why it is empty; [aimed] at with a bell to put away, it lights
/// up.
class _Mat extends StatelessWidget {
  const _Mat({required this.empty, required this.aimed});

  final bool empty;
  final bool aimed;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder(
    tween: Tween<double>(end: aimed ? 1 : 0),
    duration: MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 200),
    builder: (context, lit, child) =>
        CustomPaint(painter: _MatPainter(lit), child: child),
    child: empty
        ? const Center(
            child: Text(
              'Wszystkie treningi są ustawione',
              style: TextStyle(fontSize: 12, color: AppColors.inkMuted),
            ),
          )
        : null,
  );
}

class _MatPainter extends CustomPainter {
  const _MatPainter(this.lit);

  /// From 0, the plain mat, to 1, the mat lit up.
  final double lit;

  @override
  void paint(Canvas canvas, Size size) {
    final mat = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(18),
    );
    canvas
      ..save()
      ..clipRRect(mat)
      ..drawRRect(
        mat,
        Paint()
          ..color = Color.lerp(
            const Color(0x0D292B26),
            AppColors.brand100,
            lit,
          )!,
      )
      // The shadow its upper edge casts inside.
      ..drawPath(
        Path()
          ..fillType = PathFillType.evenOdd
          ..addRect((Offset.zero & size).inflate(8))
          ..addRRect(mat.shift(const Offset(0, 1))),
        Paint()
          ..color = AppColors.ink.withValues(alpha: 0.1 * (1 - lit))
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1),
      )
      // Lit up, a ring along its edge.
      ..drawRRect(
        mat.deflate(1),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = AppColors.brand400.withValues(alpha: lit),
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_MatPainter old) => old.lit != lit;
}

/// The shelf of the rack: its top, which the bells stand on, and its front
/// edge.
class _Shelf extends StatelessWidget {
  const _Shelf();

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      borderRadius: const BorderRadius.all(Radius.circular(7)),
      border: Border.all(color: const Color(0x0D292B26)),
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFFFFFFFF),
          Color(0xFFF2F1E8),
          Color(0xFFD7D8CB),
          Color(0xFFB8BDAB),
        ],
        stops: [0, 0.36, 0.4, 1],
      ),
      boxShadow: const [
        BoxShadow(
          color: Color(0x80343828),
          offset: Offset(0, 9),
          blurRadius: 12,
          spreadRadius: -8,
        ),
      ],
    ),
  );
}

/// The place of a day on the shelf. Without a bell on it, it shows the day
/// of the month; [open], also that a bell can be put there; [aimed] at, it
/// grows and takes the brand colour.
class _DayPlace extends StatelessWidget {
  const _DayPlace({
    required this.dayOfMonth,
    required this.taken,
    required this.open,
    required this.aimed,
  });

  final int dayOfMonth;

  /// A bell stands here: the place shows nothing.
  final bool taken;
  final bool open;
  final bool aimed;

  @override
  Widget build(BuildContext context) => AnimatedScale(
    scale: aimed && !taken ? 1.1 : 1,
    alignment: Alignment.bottomCenter,
    duration: MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 200),
    child: KettlebellPlace(
      color: aimed && !taken ? AppColors.brand600 : AppColors.inkSubtle,
      number: taken ? null : dayOfMonth,
      open: open && !taken,
    ),
  );
}

/// The name of a day under its place on the rack. [today]'s is in a filled
/// pill; the day a carried bell is [aimed] at is in a pale one.
class _DayName extends StatelessWidget {
  const _DayName(this.name, {required this.today, required this.aimed});

  final String name;
  final bool today;
  final bool aimed;

  @override
  Widget build(BuildContext context) => Center(
    child: AnimatedContainer(
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 200),
      constraints: const BoxConstraints(minWidth: 28),
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: today
            ? AppColors.brand600
            : AppColors.brand100.withValues(alpha: aimed ? 1 : 0),
        borderRadius: const BorderRadius.all(Radius.circular(10)),
      ),
      child: Center(
        widthFactor: 1,
        child: Text(
          name,
          style: TextStyle(
            fontSize: 11,
            height: 1,
            fontWeight: today || aimed ? FontWeight.w600 : FontWeight.w500,
            color: today
                ? const Color(0xFFFFFFFF)
                : aimed
                ? AppColors.brand700
                : AppColors.inkMuted,
          ),
        ),
      ),
    ),
  );
}
