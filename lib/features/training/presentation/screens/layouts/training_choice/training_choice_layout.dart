import 'package:health_force_mockup/features/training/domain/entities/session_plan.dart';
import 'package:health_force_mockup/features/training/presentation/formatters/session_format.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:health_force_mockup/shared/ui/app_background.dart';
import 'package:health_force_mockup/shared/ui/formatters/plural.dart';
import 'package:health_force_mockup/shared/ui/glass_card.dart';
import 'package:health_force_mockup/shared/ui/screen_header.dart';
import 'package:material_ui/material_ui.dart';

/// The first step of the training screen: which plan today, A or B? Above
/// the plans, when the last training was and which one it was.
class TrainingChoiceLayout extends StatelessWidget {
  const TrainingChoiceLayout({
    super.key,
    required this.plans,
    required this.today,
    required this.onChosen,
    required this.onBack,
  });

  final List<SessionPlan> plans;
  final DateTime today;
  final ValueChanged<SessionPlan> onChosen;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final done = [
      for (final plan in plans)
        if (plan.lastDate != null) plan,
    ]..sort((a, b) => b.lastDate!.compareTo(a.lastDate!));
    final last = done.firstOrNull;

    return Stack(
      fit: StackFit.expand,
      children: [
        const AppBackground(),
        SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 12,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BackLink(onTap: onBack),
                    Semantics(
                      header: true,
                      child: const Text(
                        'Który trening dziś robisz?',
                        style: TextStyle(
                          fontSize: 28,
                          height: 1.25,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.7,
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                  ],
                ),
                if (last != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: _LastTraining(
                      plan: last,
                      today: today,
                      locale: locale,
                    ),
                  ),
                for (final plan in plans)
                  _PlanCard(
                    plan: plan,
                    locale: locale,
                    onTap: () => onChosen(plan),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// "Ostatni trening": which plan and on which day, and how long ago.
class _LastTraining extends StatelessWidget {
  const _LastTraining({
    required this.plan,
    required this.today,
    required this.locale,
  });

  final SessionPlan plan;
  final DateTime today;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final date = plan.lastDate!;

    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        spacing: 12,
        children: [
          const DecoratedBox(
            decoration: BoxDecoration(
              color: Color(0xB3FFFFFF),
              shape: BoxShape.circle,
              border: Border.fromBorderSide(
                BorderSide(color: Color(0x1A292B26)),
              ),
            ),
            child: SizedBox.square(
              dimension: 40,
              child: Icon(Icons.history, size: 20, color: AppColors.inkMuted),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Ostatni trening',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.inkMuted,
                  ),
                ),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: plan.name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      TextSpan(text: ' · ${formatWeekdayDate(date, locale)} '),
                      TextSpan(
                        text: '(${formatDaysAgo(date, today)})',
                        style: const TextStyle(color: AppColors.inkMuted),
                      ),
                    ],
                  ),
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.35,
                    color: AppColors.ink,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A plan to choose: its letter, name, muscle groups and exercises.
class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.plan,
    required this.locale,
    required this.onTap,
  });

  final SessionPlan plan;
  final String locale;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final count = plan.exercises.length;
    final lastDate = plan.lastDate;

    return GlassCard(
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  spacing: 12,
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: AppColors.night900,
                        borderRadius: BorderRadius.all(Radius.circular(16)),
                      ),
                      child: ExcludeSemantics(
                        child: Text(
                          plan.letter,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFFFFFFFF),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            plan.name,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.4,
                              color: AppColors.ink,
                            ),
                          ),
                          if (plan.focus.isNotEmpty)
                            Text(
                              plan.focus,
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppColors.inkMuted,
                              ),
                            ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right,
                      size: 22,
                      color: AppColors.inkSubtle,
                    ),
                  ],
                ),
                if (count > 0) ...[
                  const SizedBox(height: 12),
                  Text(
                    plan.exercises.map((exercise) => exercise.name).join(' · '),
                    style: const TextStyle(
                      fontSize: 12.5,
                      height: 1.35,
                      color: AppColors.inkMuted,
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                Text(
                  [
                    count == 0
                        ? 'Bez ćwiczeń'
                        : '$count ${plural(count, 'ćwiczenie', 'ćwiczenia', 'ćwiczeń')}',
                    if (lastDate != null)
                      'ostatnio ${formatShortDate(lastDate, locale)}',
                  ].join(' · '),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.inkMuted,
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
