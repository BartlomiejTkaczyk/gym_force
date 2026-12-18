import 'package:gym_force/features/training/domain/entities/week_plan.dart';
import 'package:gym_force/features/training/domain/enums/week_training_status.dart';
import 'package:gym_force/features/training/presentation/tiles/week_plan_tile/kettlebell.dart';
import 'package:gym_force/features/training/presentation/tiles/week_plan_tile/week_rack.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/tile_card.dart';
import 'package:material_ui/material_ui.dart';

/// Shows the ways an extra training could be marked on the week rack, to
/// choose one. The bells themselves are the rack's own; only the mark is
/// drawn here, over the rack.
///
/// Run with `flutter run -d chrome -t lib/dev/extra_bell_preview.dart`.
void main() => runApp(const _ExtraBellPreviewApp());

/// The stage of [WeekRack]: the mat, the rack and the names of the days.
const _rackTop = 70.0;
const _stageHeight = _rackTop + 64 + 15 + 20;

/// The weekday of the extra training in every sample.
const _extraDay = DateTime.thursday;

final _weekStart = DateTime(2026, 12, 14);

/// The extra training done the day before, today's training still ahead.
final _doneSample = (
  title: 'Trening ekstra zrobiony (czwartek), dziś piątek',
  today: DateTime(2026, 12, 18),
  plan: _planWith(WeekTrainingStatus.done),
);

/// The extra training going on today.
final _activeSample = (
  title: 'Trening ekstra trwa (dziś czwartek)',
  today: DateTime(2026, 12, 17),
  plan: _planWith(WeekTrainingStatus.active),
);

/// Monday and Wednesday done, Friday ahead, and on Thursday the extra
/// training, set to [extra]. The rack draws it as an ordinary training.
WeekPlan _planWith(WeekTrainingStatus extra) => WeekPlan(
  start: _weekStart,
  trainings: [
    const WeekTraining(
      weekday: DateTime.monday,
      startMinuteOfDay: 18 * 60,
      status: WeekTrainingStatus.done,
    ),
    const WeekTraining(
      weekday: DateTime.wednesday,
      startMinuteOfDay: 18 * 60,
      status: WeekTrainingStatus.done,
    ),
    WeekTraining(
      weekday: _extraDay,
      startMinuteOfDay: 18 * 60,
      status: extra,
    ),
    const WeekTraining(weekday: DateTime.friday, startMinuteOfDay: 18 * 60),
  ],
);

enum _Variant {
  underName(
    'A',
    'Napis pod nazwą dnia',
    'Odważnik bez zmian. Pod „czw” mały napis „ekstra”; '
        'kafelek rośnie o linijkę tylko w tygodniu z treningiem ekstra.',
  ),
  tag(
    'B',
    'Metka nad odważnikiem',
    'Odważnik bez zmian. Nad uchwytem biała metka „ekstra”, '
        'w wolnym miejscu między matą a stojakiem.',
  ),
  plusBadge(
    'C',
    'Plusik na ramieniu odważnika',
    'Na lewym ramieniu kuli biała plakietka z „+”, '
        'jak ptaszek zrobionego treningu po prawej. Bez słowa „ekstra”; '
        'czytnik ekranu mówi „trening ekstra”.',
  );

  const _Variant(this.letter, this.name, this.description);

  final String letter;
  final String name;
  final String description;
}

class _ExtraBellPreviewApp extends StatelessWidget {
  const _ExtraBellPreviewApp();

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Trening ekstra',
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      backgroundColor: AppColors.mist,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            // The width of a phone.
            constraints: const BoxConstraints(maxWidth: 390),
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final variant in _Variant.values)
                    _VariantSection(
                      key: ValueKey(variant),
                      variant: variant,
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

class _VariantSection extends StatelessWidget {
  const _VariantSection({super.key, required this.variant});

  final _Variant variant;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 40),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        Text(
          'Wariant ${variant.letter}: ${variant.name}',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.ink,
          ),
        ),
        Text(
          variant.description,
          style: const TextStyle(fontSize: 13, color: AppColors.inkMuted),
        ),
        for (final sample in [_doneSample, _activeSample])
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 6,
            children: [
              Text(
                sample.title,
                style: const TextStyle(fontSize: 12, color: AppColors.inkMuted),
              ),
              TileCard(
                icon: Icons.calendar_month_outlined,
                title: 'Plan na ten tydzień',
                child: _MarkedRack(
                  variant: variant,
                  plan: sample.plan,
                  today: sample.today,
                ),
              ),
            ],
          ),
      ],
    ),
  );
}

/// The stage of the real [WeekRack] with the extra training marked as
/// [variant] shows it, and the line under the rack.
class _MarkedRack extends StatelessWidget {
  const _MarkedRack({
    required this.variant,
    required this.plan,
    required this.today,
  });

  final _Variant variant;
  final WeekPlan plan;
  final DateTime today;

  @override
  Widget build(BuildContext context) => MediaQuery(
    // Still, so the bell going up and down stays under its mark.
    data: MediaQuery.of(context).copyWith(disableAnimations: true),
    child: LayoutBuilder(
      builder: (context, constraints) {
        final cell = constraints.maxWidth / 7;
        final middle = (_extraDay - 0.5) * cell;
        final extra = plan.trainingOn(_extraDay)!;
        final colors = extra.status == WeekTrainingStatus.active
            ? BellColors.active
            : BellColors.done;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: _stageHeight,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // Only the stage: the rack's own line is left out, as a
                  // mark under the names needs the room above it.
                  Positioned.fill(
                    child: ClipRect(
                      child: OverflowBox(
                        alignment: Alignment.topCenter,
                        maxHeight: double.infinity,
                        child: AbsorbPointer(
                          child: WeekRack(
                            plan: plan,
                            today: today,
                            onStatusChosen: (_, _) {},
                            onTrainingPut: ({required from, required to}) {},
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (variant == _Variant.tag)
                    Positioned(
                      top: _rackTop - 14,
                      left: middle - cell / 2,
                      width: cell,
                      child: const Center(child: _Tag()),
                    ),
                  if (variant == _Variant.plusBadge)
                    Positioned(
                      left:
                          middle -
                          Kettlebell.size.width / 2 +
                          _PlusBadge.center.dx -
                          _PlusBadge.radius,
                      top: _rackTop + _PlusBadge.center.dy - _PlusBadge.radius,
                      child: _PlusBadge(colors: colors),
                    ),
                ],
              ),
            ),
            if (variant == _Variant.underName)
              SizedBox(
                height: 14,
                child: Stack(
                  children: [
                    Positioned(
                      left: middle - cell / 2,
                      width: cell,
                      top: 1,
                      child: const Center(
                        child: Text(
                          'ekstra',
                          style: TextStyle(
                            fontSize: 10,
                            height: 1,
                            fontWeight: FontWeight.w600,
                            color: AppColors.brand700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 8),
            const Text(
              'Przeciągnij odważnik, żeby zmienić dzień treningu. '
              'Stuknij go, żeby zmienić status.',
              style: TextStyle(
                fontSize: 12,
                height: 17 / 12,
                color: AppColors.inkMuted,
              ),
            ),
          ],
        );
      },
    ),
  );
}

/// A small white tag with "ekstra" over the handle of a bell.
class _Tag extends StatelessWidget {
  const _Tag();

  @override
  Widget build(BuildContext context) => const DecoratedBox(
    decoration: BoxDecoration(
      color: Color(0xFFFFFFFF),
      borderRadius: BorderRadius.all(Radius.circular(6)),
      border: Border.fromBorderSide(BorderSide(color: AppColors.rule)),
      boxShadow: [
        BoxShadow(
          color: Color(0x1F292B26),
          offset: Offset(0, 1),
          blurRadius: 2,
        ),
      ],
    ),
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 1.5),
      child: Text(
        'ekstra',
        style: TextStyle(
          fontSize: 9,
          height: 1,
          fontWeight: FontWeight.w600,
          color: AppColors.brand700,
        ),
      ),
    ),
  );
}

/// A white badge with a plus on the left shoulder of a bell, the mirror of
/// the tick of a training done.
class _PlusBadge extends StatelessWidget {
  const _PlusBadge({required this.colors});

  /// Where the badge is on a bell of [Kettlebell.size], and how big.
  static const _scale = 52 / 44;
  static const center = Offset(8.4 * _scale, 23.4 * _scale);
  static const radius = 6.2 * _scale;

  final BellColors colors;

  @override
  Widget build(BuildContext context) => Container(
    width: radius * 2,
    height: radius * 2,
    decoration: BoxDecoration(
      color: const Color(0xFFFFFFFF),
      shape: BoxShape.circle,
      border: Border.all(
        color: colors.deep.withValues(alpha: 0.3),
        width: 0.8,
      ),
    ),
    child: Icon(Icons.add, size: 11, color: colors.deep),
  );
}
