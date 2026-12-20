import 'package:gym_force/features/training/domain/entities/week_plan.dart';
import 'package:gym_force/features/training/domain/enums/week_training_status.dart';
import 'package:gym_force/features/training/presentation/tiles/week_plan_tile/week_rack.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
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
const _shelfMiddle = _rackTop + 59 + 6.5;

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
    WeekTraining(weekday: _extraDay, startMinuteOfDay: 18 * 60, status: extra),
    const WeekTraining(weekday: DateTime.friday, startMinuteOfDay: 18 * 60),
  ],
);

enum _Variant {
  plain(
    'A',
    'Napis pod nazwą dnia',
    'Odważnik bez zmian. Pod „Cz” mały napis „ekstra”; '
        'kafelek rośnie o linijkę tylko w tygodniu z treningiem ekstra.',
    glow: 0,
  ),
  softGlow(
    'A1',
    'Napis i delikatna złota poświata',
    'Jak A, a za odważnikiem delikatna złota poświata.',
    glow: 0.75,
  ),
  strongGlow(
    'A2',
    'Napis i wyraźna złota poświata',
    'Jak A, a za odważnikiem wyraźniejsza złota poświata.',
    glow: 1,
  );

  const _Variant(
    this.letter,
    this.name,
    this.description, {
    required this.glow,
  });

  final String letter;
  final String name;
  final String description;

  /// How strong the glow behind the bell is, from 0, none, to 1.
  final double glow;
}

class _ExtraBellPreviewApp extends StatelessWidget {
  const _ExtraBellPreviewApp();

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Trening ekstra',
    debugShowCheckedModeBanner: false,
    // The rack takes its texts from the app's translations; the preview
    // itself is in Polish.
    locale: const Locale('pl'),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: appLocalizationsDelegates,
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
                    _VariantSection(key: ValueKey(variant), variant: variant),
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

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: _stageHeight,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  if (variant.glow > 0)
                    Positioned(
                      left: middle - _Glow.size / 2,
                      top: _rackTop + _Glow.ballMiddle - _Glow.size / 2,
                      width: _Glow.size,
                      // It ends at the middle of the shelf the bell stands
                      // on, not under it.
                      height:
                          _shelfMiddle -
                          (_rackTop + _Glow.ballMiddle - _Glow.size / 2),
                      child: ClipRect(
                        child: OverflowBox(
                          alignment: Alignment.topCenter,
                          minHeight: _Glow.size,
                          maxHeight: _Glow.size,
                          child: _Glow(strength: variant.glow),
                        ),
                      ),
                    ),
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
                ],
              ),
            ),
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

/// A soft golden glow behind the ball of a bell, at [strength] from 0 to 1.
class _Glow extends StatelessWidget {
  const _Glow({required this.strength});

  static const size = 96.0;

  /// The middle of the ball, from the top of a bell's box.
  static const ballMiddle = 40.0;

  static const _gold = Color(0xFFF2C14E);

  final double strength;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            _gold.withValues(alpha: strength),
            _gold.withValues(alpha: strength * 0.7),
            _gold.withValues(alpha: 0),
          ],
          stops: const [0, 0.55, 1],
        ),
      ),
    ),
  );
}
