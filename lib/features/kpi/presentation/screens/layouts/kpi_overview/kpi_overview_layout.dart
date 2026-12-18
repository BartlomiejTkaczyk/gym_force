import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/features/kpi/domain/entities/circumference_measurement.dart';
import 'package:gym_force/features/kpi/domain/entities/plan_progress.dart';
import 'package:gym_force/features/kpi/domain/entities/progress_photo.dart';
import 'package:gym_force/features/kpi/domain/entities/training_history.dart';
import 'package:gym_force/features/kpi/domain/entities/weight_measurement.dart';
import 'package:gym_force/features/kpi/presentation/formatters/kpi_format.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/circumferences_card.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/measure_tabs.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/photos_card.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/plan_weeks.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/strength_card.dart';
import 'package:gym_force/features/kpi/presentation/screens/widgets/weight_card.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/app_background.dart';
import 'package:gym_force/shared/ui/screen_header.dart';
import 'package:material_ui/material_ui.dart';

/// What the full view of KPI shows: the measurements, the trainings and
/// the photos, as read.
class KpiOverviewData {
  const KpiOverviewData({
    required this.planStartDate,
    required this.showPreviousPhotos,
    required this.photosEveryDays,
    required this.weights,
    required this.circumferences,
    required this.history,
    required this.photos,
  });

  /// The start of the plan; null until the user sets it.
  final DateTime? planStartDate;

  /// Whether the body photos show without being asked for.
  final bool showPreviousPhotos;

  /// The days between two sets of body photos.
  final int photosEveryDays;
  final List<WeightMeasurement> weights;
  final List<CircumferenceMeasurement> circumferences;
  final TrainingHistory history;
  final List<ProgressPhoto> photos;
}

/// The composition of the full view of KPI: the title with the week of the
/// plan and its twelve weeks, then "Pomiar" with a menu of the four
/// measurements and the card of the chosen one. The menu stays at the top
/// while the card scrolls under it.
///
/// Shows only the top while [data] is being read, and a way to try again
/// when reading it [failed].
class KpiOverviewLayout extends HookWidget {
  const KpiOverviewLayout({
    super.key,
    required this.today,
    required this.data,
    this.failed = false,
    required this.onPhotoRemoved,
    required this.onRetry,
    required this.onBack,
  });

  final DateTime today;
  final KpiOverviewData? data;
  final bool failed;

  /// Called with the id of the photo to remove.
  final ValueChanged<String> onPhotoRemoved;
  final VoidCallback onRetry;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final data = this.data;
    final selected = useState(MeasureTab.weight);
    // From which side the chosen card comes in: -1 from the left, 1 from
    // the right.
    final side = useRef(1);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final start = data?.planStartDate;
    final plan = start == null
        ? null
        : PlanProgress(startDate: start, today: today);

    void choose(MeasureTab tab) {
      if (tab == selected.value) return;
      side.value = tab.index > selected.value.index ? 1 : -1;
      selected.value = tab;
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        const AppBackground(),
        SafeArea(
          bottom: false,
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BackLink(onTap: onBack),
                      Text(
                        context.l10n.kpiAreaName,
                        style: const TextStyle(
                          fontSize: 34,
                          height: 1.15,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.85,
                          color: AppColors.ink,
                        ),
                      ),
                      if (data != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          plan == null
                              ? context.l10n.kpiOverviewSetStart
                              : plan.isBeforeStart
                              ? context.l10n.kpiOverviewStartsOn(
                                  formatShortDate(plan.startDate, locale),
                                )
                              : plan.isOver
                              ? context.l10n.kpiOverviewPlanComplete(
                                  PlanProgress.planWeeks,
                                )
                              : context.l10n.kpiOverviewPlanWeek(
                                  plan.week,
                                  PlanProgress.planWeeks,
                                ),
                          style: const TextStyle(
                            fontSize: 15,
                            color: AppColors.inkMuted,
                          ),
                        ),
                        const SizedBox(height: 14),
                        PlanWeeks(week: plan?.week ?? 0),
                      ],
                    ],
                  ),
                ),
              ),
              if (data != null) ...[
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                    child: Text(
                      context.l10n.kpiOverviewMeasurement,
                      style: const TextStyle(
                        fontSize: 22,
                        height: 1.2,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.55,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                ),
                SliverPersistentHeader(
                  pinned: true,
                  delegate: _MenuDelegate(
                    value: selected.value,
                    onChanged: choose,
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    20,
                    0,
                    20,
                    MediaQuery.paddingOf(context).bottom + 32,
                  ),
                  sliver: SliverToBoxAdapter(
                    // Only the chosen card is built: another tab starts it
                    // afresh, and hides the photos again.
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 320),
                      switchInCurve: const Cubic(0.2, 0.8, 0.2, 1),
                      layoutBuilder: (current, previous) =>
                          current ?? const SizedBox.shrink(),
                      transitionBuilder: (child, animation) => FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween(
                            begin: Offset(0.08 * side.value, 0),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        ),
                      ),
                      child: KeyedSubtree(
                        key: ValueKey(selected.value),
                        child: switch (selected.value) {
                          MeasureTab.weight => WeightCard(
                            weights: data.weights,
                          ),
                          MeasureTab.strength => StrengthCard(
                            history: data.history,
                          ),
                          MeasureTab.circumferences => CircumferencesCard(
                            circumferences: data.circumferences,
                          ),
                          MeasureTab.photos => PhotosCard(
                            photos: data.photos,
                            planStartDate: data.planStartDate,
                            everyDays: data.photosEveryDays,
                            startsShown: data.showPreviousPhotos,
                            onRemove: onPhotoRemoved,
                          ),
                        },
                      ),
                    ),
                  ),
                ),
              ] else if (failed)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: _LoadError(onRetry: onRetry),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// The menu of the measurements as a header that stays at the top; under
/// it the page's own colour, fading out at the lower edge, hides what
/// scrolls past.
class _MenuDelegate extends SliverPersistentHeaderDelegate {
  const _MenuDelegate({required this.value, required this.onChanged});

  final MeasureTab value;
  final ValueChanged<MeasureTab> onChanged;

  static const _top = 12.0;
  static const _bottom = 14.0;

  @override
  double get minExtent => _top + MeasureTabs.height + _bottom;

  @override
  double get maxExtent => minExtent;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) => DecoratedBox(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [AppColors.mist, AppColors.mist, Color(0x00F6F5F1)],
        stops: [0, 0.84, 1],
      ),
    ),
    child: Padding(
      padding: const EdgeInsets.fromLTRB(20, _top, 20, _bottom),
      child: MeasureTabs(value: value, onChanged: onChanged),
    ),
  );

  @override
  bool shouldRebuild(_MenuDelegate oldDelegate) => oldDelegate.value != value;
}

/// Says that the data could not be read, with a way to try again.
class _LoadError extends StatelessWidget {
  const _LoadError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 8,
    children: [
      Text(
        context.l10n.kpiOverviewLoadFailed,
        style: const TextStyle(fontSize: 15, color: AppColors.inkMuted),
      ),
      Semantics(
        button: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onRetry,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              context.l10n.commonRetry,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.brand600,
              ),
            ),
          ),
        ),
      ),
    ],
  );
}
